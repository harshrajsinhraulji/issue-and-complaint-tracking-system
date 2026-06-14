# Enterprise Complaint & Issue Tracking System - Visual Design

Below are the architectural and database diagrams for the project. These visuals will help you understand how data flows and how tables relate to one another.

## 1. Database Entity-Relationship Diagram (ERD)

This diagram shows the 3rd Normal Form (3NF) database schema we designed. It illustrates how the tables connect via Primary and Foreign Keys.

```mermaid
erDiagram
    users {
        int id PK
        varchar first_name
        varchar last_name
        varchar email
        varchar password_hash
        int department_id FK
    }
    
    roles {
        int id PK
        varchar name
    }
    
    departments {
        int id PK
        varchar name
        varchar description
    }
    
    user_roles {
        int user_id FK
        int role_id FK
    }
    
    complaints {
        int id PK
        varchar tracking_id
        varchar title
        varchar status
        varchar priority
        int customer_id FK
        int assigned_to FK
        int department_id FK
        timestamp deadline_time
    }
    
    comments {
        int id PK
        int complaint_id FK
        int user_id FK
        text comment_text
    }
    
    attachments {
        int id PK
        int complaint_id FK
        int uploaded_by FK
        varchar file_path
    }
    
    audit_logs {
        int id PK
        varchar entity_name
        int entity_id
        varchar action
        int performed_by FK
        text old_value
        text new_value
    }
    
    escalations {
        int id PK
        int complaint_id FK
        int escalated_to FK
    }

    %% Relationships
    departments ||--o{ users : "employs"
    users ||--o{ user_roles : "has"
    roles ||--o{ user_roles : "belongs to"
    
    users ||--o{ complaints : "creates (customer)"
    users ||--o{ complaints : "resolves (agent)"
    departments ||--o{ complaints : "owns"
    
    complaints ||--o{ comments : "contains"
    users ||--o{ comments : "writes"
    
    complaints ||--o{ attachments : "has"
    
    complaints ||--o{ escalations : "triggers"
    users ||--o{ escalations : "assigned to (manager)"
    
    users ||--o{ audit_logs : "performs"
```

## 2. Complaint Lifecycle (State Machine)

A complaint cannot magically jump from `CREATED` to `CLOSED`. It must follow strict business rules. This state machine diagram shows the allowed transitions.

```mermaid
stateDiagram-v2
    [*] --> CREATED : Customer submits complaint
    
    CREATED --> ASSIGNED : Manager assigns OR Agent picks up
    
    ASSIGNED --> IN_PROGRESS : Agent starts working
    
    IN_PROGRESS --> PENDING_CUSTOMER : Agent asks customer for info
    PENDING_CUSTOMER --> IN_PROGRESS : Customer replies
    
    IN_PROGRESS --> RESOLVED : Agent provides solution
    
    RESOLVED --> CLOSED : Customer accepts solution
    RESOLVED --> IN_PROGRESS : Customer rejects solution
    
    IN_PROGRESS --> ESCALATED : SLA Deadline Breached
    ASSIGNED --> ESCALATED : SLA Deadline Breached
    
    ESCALATED --> IN_PROGRESS : Manager reassigns issue
    
    CLOSED --> [*]
```

## 3. N-Tier Application Architecture

This is how our Spring Boot application is structured. A request comes from the internet and flows down through the layers to the database.

```mermaid
flowchart TD
    Client[Client / Frontend / Postman] -->|HTTP Request / JSON| Controller[Controller Layer\n@RestController]
    
    subgraph Spring Boot Application
        Controller -->|DTOs| Security[Spring Security Filter Chain\nJWT Validation]
        Security --> Controller
        
        Controller -->|Calls Methods| Service[Service Layer\n@Service\nBusiness Logic & Workflows]
        
        Service -->|Calls Interface| Repository[Repository Layer\nSpring Data JPA\n@Repository]
        
        Service -.->|Throws| Exception[Global Exception Handler\n@ControllerAdvice]
    end
    
    Repository <-->|SQL Queries / Entities| DB[(PostgreSQL Database)]
```
