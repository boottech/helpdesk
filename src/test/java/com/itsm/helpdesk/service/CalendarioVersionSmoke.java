package com.itsm.helpdesk.service;
import java.time.*;
public class CalendarioVersionSmoke {
 public static void main(String[] args)throws Exception{
 var c=CalendarioVersion.parse("1,08:00,12:00\n1,13:00,17:00\n2,08:00,17:00\nF,2026-12-08");
 var a=LocalDateTime.parse("2026-12-07T11:00");
 if(c.minutos(a,LocalDateTime.parse("2026-12-07T14:00"))!=120)throw new AssertionError("pausa almuerzo");
 if(!c.vencer(a,120).equals(LocalDateTime.parse("2026-12-07T14:00")))throw new AssertionError("vencimiento");
 if(!c.serializar().equals(CalendarioVersion.parse(c.serializar()).serializar()))throw new AssertionError("version");
 if(c.minutos(a,LocalDateTime.parse("2026-12-08T17:00"))!=300)throw new AssertionError("feriado");
 System.out.println("4 pruebas de calendario aprobadas");
 }
}
