-- ==============================================================================
-- Enterprise Complaint & Issue Tracking System - Database Schema Initialization
-- ==============================================================================

-- 1. Departments Table
-- Why: Stores organizational units (e.g., IT, HR, Billing).
-- Types: VARCHAR for names.
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. Roles Table
-- Why: RBAC (Role-Based Access Control) definition. 
CREATE TABLE roles (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE -- e.g., ROLE_CUSTOMER, ROLE_SUPPORT_AGENT, ROLE_ADMIN
);

-- 3. Users Table
-- Why: Central entity for authentication and system mapping.
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    department_id INTEGER REFERENCES departments(id) ON DELETE SET NULL, -- Customers won't have a department
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 4. User_Roles Table (Many-to-Many mapping)
-- Why: A user can have multiple roles (e.g., Support Agent + Admin).
CREATE TABLE user_roles (
    user_id INTEGER NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    role_id INTEGER NOT NULL REFERENCES roles(id) ON DELETE CASCADE,
    PRIMARY KEY (user_id, role_id)
);

-- 5. SLA Configurations
-- Why: Stores resolution deadlines based on priority.
CREATE TABLE sla_configurations (
    id SERIAL PRIMARY KEY,
    priority VARCHAR(20) NOT NULL UNIQUE, -- LOW, MEDIUM, HIGH, CRITICAL
    resolve_within_hours INTEGER NOT NULL
);

-- 6. Complaints Table
-- Why: Core entity tracking the actual issue.
CREATE TABLE complaints (
    id SERIAL PRIMARY KEY,
    tracking_id VARCHAR(50) NOT NULL UNIQUE, -- e.g., COMP-2023-1001 (Business readable ID)
    title VARCHAR(200) NOT NULL,
    description TEXT NOT NULL,
    status VARCHAR(50) NOT NULL, -- CREATED, ASSIGNED, IN_PROGRESS, RESOLVED, CLOSED, ESCALATED
    priority VARCHAR(20) NOT NULL, -- LOW, MEDIUM, HIGH, CRITICAL
    customer_id INTEGER NOT NULL REFERENCES users(id),
    assigned_to INTEGER REFERENCES users(id) ON DELETE SET NULL,
    department_id INTEGER NOT NULL REFERENCES departments(id),
    deadline_time TIMESTAMP, -- Calculated based on SLA
    resolved_at TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Indexing: We index frequently searched columns.
CREATE INDEX idx_complaints_status ON complaints(status);
CREATE INDEX idx_complaints_customer ON complaints(customer_id);
CREATE INDEX idx_complaints_assigned ON complaints(assigned_to);

-- 7. Comments Table
-- Why: Allows discussion between Customers and Support Agents.
CREATE TABLE comments (
    id SERIAL PRIMARY KEY,
    complaint_id INTEGER NOT NULL REFERENCES complaints(id) ON DELETE CASCADE,
    user_id INTEGER NOT NULL REFERENCES users(id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 8. Attachments Table
-- Why: Stores metadata for uploaded files (images, PDFs) related to a complaint.
CREATE TABLE attachments (
    id SERIAL PRIMARY KEY,
    complaint_id INTEGER NOT NULL REFERENCES complaints(id) ON DELETE CASCADE,
    uploaded_by INTEGER NOT NULL REFERENCES users(id),
    file_name VARCHAR(255) NOT NULL,
    file_type VARCHAR(50) NOT NULL,
    file_path VARCHAR(500) NOT NULL, -- S3 link or local path
    uploaded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 9. Escalations Table
-- Why: Tracks when a complaint breaches SLA and gets escalated to management.
CREATE TABLE escalations (
    id SERIAL PRIMARY KEY,
    complaint_id INTEGER NOT NULL REFERENCES complaints(id) ON DELETE CASCADE,
    escalated_by INTEGER REFERENCES users(id), -- Null if system escalated automatically
    escalated_to INTEGER NOT NULL REFERENCES users(id), -- Manager who received it
    reason TEXT NOT NULL,
    escalation_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 10. Audit Logs Table
-- Why: Strict enterprise traceability. "Who changed what."
CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    entity_name VARCHAR(50) NOT NULL, -- e.g., COMPLAINT, USER
    entity_id INTEGER NOT NULL,
    action VARCHAR(50) NOT NULL, -- e.g., CREATE, UPDATE, DELETE, STATUS_CHANGE
    performed_by INTEGER REFERENCES users(id),
    old_value TEXT, -- JSON representation of previous state
    new_value TEXT, -- JSON representation of new state
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Indexing for fast audit lookups
CREATE INDEX idx_audit_entity ON audit_logs(entity_name, entity_id);

-- 11. Notifications Table
-- Why: Async system alerts to users (e.g., "Your complaint is resolved").
CREATE TABLE notifications (
    id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    message TEXT NOT NULL,
    is_read BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
