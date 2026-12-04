package com.itsm.helpdesk.service;
import com.itsm.helpdesk.config.DatabaseConfig;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebListener;
import java.sql.*;
import java.util.concurrent.*;
@WebListener public class SlaScheduler implements ServletContextListener {
 private ScheduledExecutorService executor;
 public void contextInitialized(ServletContextEvent e){executor=Executors.newSingleThreadScheduledExecutor();executor.scheduleWithFixedDelay(()->{try{tick();}catch(Exception ex){e.getServletContext().log("Error en alertas SLA",ex);}},30,60,TimeUnit.SECONDS);}
 public void contextDestroyed(ServletContextEvent e){if(executor!=null)executor.shutdownNow();}
 public static void tick()throws SQLException{
  try(Connection c=DatabaseConfig.getConnection()){c.setAutoCommit(false);try{
   try(Statement s=c.createStatement()){s.execute("DECLARE @r int; EXEC @r=sp_getapplock @Resource='nexus-sla-alertas',@LockMode='Exclusive',@LockOwner='Transaction',@LockTimeout=0; IF @r<0 THROW 51010,'Scheduler ocupado',1;");}
   SlaMonitor.ejecutar(c); Eventos.procesar(c); c.commit();}catch(SQLException ex){c.rollback();throw ex;}}
 }
}
