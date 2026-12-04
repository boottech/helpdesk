package com.itsm.helpdesk.service;
import java.time.*; import java.util.*;
public class SlaSmoke {
 public static void main(String[] args)throws Exception{
  Map<Integer,List<LocalTime[]>> h=new HashMap<>();for(int i=1;i<=5;i++)h.put(i,List.of(new LocalTime[]{LocalTime.of(8,0),LocalTime.of(12,0)},new LocalTime[]{LocalTime.of(13,0),LocalTime.of(17,0)}));
  check(SlaCalculatorService.calcular(LocalDateTime.parse("2026-12-04T16:30"),90,h,Set.of(LocalDate.parse("2026-12-07"))),"2026-12-08T09:00");
  check(SlaCalculatorService.calcular(LocalDateTime.parse("2026-12-04T11:30"),90,h,Set.of()),"2026-12-04T14:00");
  check(SlaCalculatorService.calcular(LocalDateTime.parse("2026-12-04T07:00"),60,h,Set.of()),"2026-12-04T09:00");
  System.out.println("3 pruebas SLA aprobadas");
 }
 static void check(LocalDateTime actual,String expected){if(!actual.equals(LocalDateTime.parse(expected)))throw new AssertionError(actual);}
}
