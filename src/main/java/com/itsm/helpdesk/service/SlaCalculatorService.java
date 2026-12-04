package com.itsm.helpdesk.service;

import com.itsm.helpdesk.config.DatabaseConfig;
import com.itsm.helpdesk.model.SlaPolitica;

import java.sql.*;
import java.time.*;
import java.util.*;

public class SlaCalculatorService {

    public String calcularPrioridadITIL(String impacto, String urgencia) {
        if ("ALTO".equals(impacto) && "ALTA".equals(urgencia)) return "CRITICA";
        if ("ALTO".equals(impacto) || "ALTA".equals(urgencia)) return "ALTA";
        if ("MEDIO".equals(impacto) && "MEDIA".equals(urgencia)) return "MEDIA";
        return "BAJA";
    }

    public SlaPolitica seleccionarPoliticaSla(String prioridad,int categoria,int oficina,String tipo) throws SQLException {
        String sql = "SELECT TOP 1 * FROM sla_politicas WHERE prioridad = ? AND activo = 1 AND (id_categoria IS NULL OR id_categoria=?) AND (id_oficina IS NULL OR id_oficina=?) AND (tipo_ticket IS NULL OR tipo_ticket=?) ORDER BY (CASE WHEN id_categoria IS NULL THEN 0 ELSE 1 END + CASE WHEN id_oficina IS NULL THEN 0 ELSE 1 END + CASE WHEN tipo_ticket IS NULL THEN 0 ELSE 1 END) DESC,id_sla ASC";
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, prioridad); ps.setInt(2,categoria); ps.setInt(3,oficina); ps.setString(4,tipo);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    SlaPolitica s = new SlaPolitica();
                    s.setIdSla(rs.getInt("id_sla"));
                    s.setNombre(rs.getString("nombre"));
                    s.setPrioridad(rs.getString("prioridad"));
                    s.setTiempoRespuestaMin(rs.getInt("tiempo_respuesta_min"));
                    s.setTiempoResolucionMin(rs.getInt("tiempo_resolucion_min"));
                    s.setPermitePausa(rs.getBoolean("permite_pausa"));
                    s.setIdCalendario(rs.getInt("id_calendario"));
                    return s;
                }
            }
        }
        throw new SQLException("No existe política SLA activa para prioridad: " + prioridad);
    }

    public LocalDateTime calcularVencimientoLaboral(LocalDateTime inicio, int minutosObjetivo, int idCalendario) throws SQLException {
        Map<Integer, List<LocalTime[]>> horarios = new HashMap<>();
        Set<LocalDate> feriados = new HashSet<>();

        try (Connection conn = DatabaseConfig.getConnection()) {
            try (PreparedStatement ps = conn.prepareStatement(
                "SELECT dia_semana, hora_inicio, hora_fin, es_laboral FROM calendario_horarios WHERE id_calendario = ?")) {
                ps.setInt(1, idCalendario);
                try (ResultSet rs = ps.executeQuery()) {
                    while (rs.next()) {
                        if (rs.getBoolean("es_laboral")) {
                            horarios.computeIfAbsent(rs.getInt("dia_semana"), k->new ArrayList<>()).add(new LocalTime[]{
                                rs.getTime("hora_inicio").toLocalTime(),
                                rs.getTime("hora_fin").toLocalTime()
                            });
                        }
                    }
                }
            }
            try (PreparedStatement ps = conn.prepareStatement(
                "SELECT fecha FROM calendario_feriados WHERE id_calendario = ?")) {
                ps.setInt(1, idCalendario);
                try (ResultSet rs = ps.executeQuery()) {
                    while (rs.next()) {
                        feriados.add(rs.getDate("fecha").toLocalDate());
                    }
                }
            }
        }

        return calcular(inicio,minutosObjetivo,horarios,feriados);
    }
    public int minutosHabiles(LocalDateTime inicio,LocalDateTime fin,int calendario)throws SQLException {
        if(!fin.isAfter(inicio))return 0;
        int lo=0,hi=(int)Math.min(Integer.MAX_VALUE-1,Duration.between(inicio,fin).toMinutes()+1);
        while(lo<hi){int mid=lo+(hi-lo+1)/2;if(!calcularVencimientoLaboral(inicio,mid,calendario).isAfter(fin))lo=mid;else hi=mid-1;}return lo;
    }
    public static LocalDateTime calcular(LocalDateTime inicio,int minutos,Map<Integer,List<LocalTime[]>> horarios,Set<LocalDate> feriados) throws SQLException {
        if(minutos<0 || horarios.isEmpty()) throw new SQLException("Calendario sin horario válido");
        if(minutos==0)return inicio;
        long segundos=minutos*60L;
        for(int dia=0;dia<3660;dia++){
            LocalDate fecha=inicio.toLocalDate().plusDays(dia);
            if(feriados.contains(fecha))continue;
            var intervalos=new ArrayList<>(horarios.getOrDefault(fecha.getDayOfWeek().getValue(),List.of()));
            intervalos.sort(Comparator.comparing(a->a[0]));
            LocalDateTime anterior=fecha.atStartOfDay();
            for(var h:intervalos){LocalDateTime a=fecha.atTime(h[0]),b=fecha.atTime(h[1]);if(!b.isAfter(a)||a.isBefore(anterior))throw new SQLException("Intervalos laborales inválidos");anterior=b;if(a.isBefore(inicio))a=inicio;if(!b.isAfter(a))continue;long disponibles=Duration.between(a,b).getSeconds();if(segundos<=disponibles)return a.plusSeconds(segundos);segundos-=disponibles;}
        }
        throw new SQLException("No se pudo calcular el vencimiento");
    }
}
