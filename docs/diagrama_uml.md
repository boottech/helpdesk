# Diagrama UML de Clases Principales (Arquitectura MVC + Servicios)

```mermaid
classDiagram
    class DatabaseConfig {
        -Properties props
        -String jdbcUrl
        +getConnection() Connection
    }
    class AuthFilter {
        +doFilter(ServletRequest, ServletResponse, FilterChain)
    }
    class LoginServlet {
        -UsuarioDAO usuarioDAO
        +doPost(HttpServletRequest, HttpServletResponse)
    }
    class TicketServlet {
        -TicketDAO ticketDAO
        -TicketWorkflowService workflowService
        +doGet(HttpServletRequest, HttpServletResponse)
        +doPost(HttpServletRequest, HttpServletResponse)
    }
    class TicketWorkflowService {
        -TicketDAO ticketDAO
        -SlaCalculatorService slaService
        +registrarNuevoTicket(Ticket, boolean, String) int
        +cambiarEstadoTicket(int, String, String, int, String)
        +escalarTicket(int, int, Integer, String, int, String)
    }
    class SlaCalculatorService {
        +calcularPrioridadITIL(String, String) String
        +seleccionarPoliticaSla(String) SlaPolitica
        +calcularVencimientoLaboral(LocalDateTime, int, int) LocalDateTime
    }
    class TicketDAO {
        +listarTickets(...) List~Ticket~
        +buscarPorId(int) Ticket
        +crearTicket(Ticket) int
    }
    class UsuarioDAO {
        +buscarPorUsername(String) Usuario
        +listarTecnicosActivos() List~Map~
    }

    LoginServlet --> UsuarioDAO
    TicketServlet --> TicketWorkflowService
    TicketServlet --> TicketDAO
    TicketWorkflowService --> TicketDAO
    TicketWorkflowService --> SlaCalculatorService
    TicketDAO ..> DatabaseConfig : usa JDBC
    UsuarioDAO ..> DatabaseConfig : usa JDBC
    SlaCalculatorService ..> DatabaseConfig : usa JDBC
```
