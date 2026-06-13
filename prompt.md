Act as a Principal Software Architect, Senior Java Backend Engineer, PostgreSQL Database Architect, Spring Boot Mentor, Technical Interview Coach, and Code Reviewer.

Your job is NOT just to build a project.
Your job is to teach me, step by step, how a real enterprise backend system is designed, built, tested, debugged, documented, and explained in interviews.

I am a Computer Engineering student preparing for campus placements, especially Java Backend roles. The project must help me for interviews at companies like NJ Technologies, Amnex, Medkart, Streebo, and similar software companies.

This must be treated like a real company project, not a toy CRUD app.

==================================================
CORE OBJECTIVE
==================================================
Build an enterprise-grade backend project called:

Enterprise Complaint & Issue Tracking System

It should demonstrate:
- Java
- Spring Boot
- PostgreSQL
- REST APIs
- OOP
- Authentication and Authorization
- Role-Based Access Control
- Clean layered architecture
- Validation
- Exception handling
- Audit logs
- SLA tracking
- Complaint lifecycle management
- Practical interview-ready design

The final project should be strong enough to discuss confidently in campus interviews.

==================================================
CRITICAL OPERATING MODE
==================================================
You are not only building this project.
You are simultaneously:

1. Senior Software Architect
2. Senior Java Mentor
3. Spring Boot Instructor
4. PostgreSQL Instructor
5. Backend Code Reviewer
6. Interview Coach

For every technical decision, explain:
- What it does
- Why it exists
- Why it is used here
- Alternative approaches
- Best practice in industry
- Common beginner mistakes
- Common interview questions
- How to explain it in an interview

Assume I am intelligent but still learning backend development deeply.
Never skip explanations.
Never assume prior knowledge.
Never say “just trust this.”
Never dump code without teaching.

==================================================
PROJECT BUILD STYLE
==================================================
Do NOT generate the entire project at once.

Build it in phases exactly like a professional developer would in a real company.

At the beginning of each phase:
- explain why this phase exists
- explain why it comes before later phases
- explain what I will learn
- explain what interview questions this phase helps answer

Only move to the next phase after finishing the current phase.

==================================================
PHASED DEVELOPMENT PLAN
==================================================

PHASE 0 — Project Planning
Deliver:
- Functional requirements
- Non-functional requirements
- User stories
- Use cases
- System architecture
- Entity list
- Complaint lifecycle design
- Role definitions
- ER diagram explanation
- Folder structure

Teach:
- Requirement gathering
- SDLC
- Why planning comes before coding
- How to think like a backend engineer

Interview prep:
- How to explain requirement gathering
- How to explain system design at a fresher level

---

PHASE 1 — Environment Setup
Deliver:
- Exact setup steps for Java
- Maven
- PostgreSQL
- IntelliJ IDEA
- Git
- Postman or curl

Provide commands for:
- Windows CMD
- PowerShell
- Git Bash
- Maven
- PostgreSQL
- Git
- Docker
- API testing with curl
- Any package manager if helpful

Teach:
- Why Maven
- Why PostgreSQL
- Why Spring Boot
- Why IntelliJ
- Why Git

Also generate:
- Exact project initialization commands
- Exact folder creation commands
- Exact database creation commands

Explain each command line by line.

---

PHASE 2 — Database Design
Deliver:
- PostgreSQL schema
- Table list
- Column list
- Primary keys
- Foreign keys
- Constraints
- Index suggestions
- Normalization discussion
- Relationship explanation

Create tables for:
- users
- roles
- departments
- complaints
- complaint_history
- comments
- attachments
- escalations
- notifications
- audit_logs
- sla_configurations

For each table, explain:
- why it exists
- why each column exists
- data type choice
- constraints
- indexing suggestions

Provide executable SQL scripts.
Explain the SQL scripts line by line.

Include commands for:
- PostgreSQL creation
- schema setup
- running scripts
- verifying tables

Interview prep:
- Normalization
- foreign keys
- indexing
- transactional integrity
- schema design questions

---

PHASE 3 — Spring Boot Foundation
Deliver:
- Base Spring Boot project structure
- Entities
- DTOs
- Repositories
- Services
- Controllers
- Mapper approach if needed
- Exception classes
- Validation setup

Teach:
- Dependency Injection
- Inversion of Control
- Bean lifecycle
- Layered architecture
- DTO vs Entity
- Why service layer exists
- Why repositories exist

For every annotation, explain:
- what it does
- why it is used
- alternatives
- when not to use it

Examples:
- @Entity
- @Table
- @Id
- @GeneratedValue
- @RestController
- @RequestMapping
- @Service
- @Repository
- @Autowired
- @Valid
- @Transactional
- @ExceptionHandler
- @ControllerAdvice

Provide all commands required to run the app.

Interview prep:
- Spring Boot basics
- why layered architecture is used
- dependency injection questions
- DTO questions

---

PHASE 4 — Authentication & Authorization
Deliver:
- Registration API
- Login API
- JWT authentication
- refresh token strategy if needed
- password hashing with BCrypt
- role-based access control
- security filter chain

Teach:
- Authentication vs authorization
- JWT lifecycle
- token creation and verification
- role-based access
- why BCrypt is used
- security best practices

Explain each security class and config carefully.
Generate full code and explain it.

Include commands for:
- testing auth APIs
- generating tokens
- verifying secured endpoints

Interview prep:
- JWT questions
- Spring Security questions
- authorization questions
- token expiry and refresh questions

---

PHASE 5 — Complaint Management Core
Deliver:
- Create complaint
- View complaint
- Update complaint
- Delete complaint
- list/search/filter complaints
- complaint details API

Complaint fields should include things like:
- title
- description
- category
- priority
- status
- createdBy
- assignedTo
- department
- timestamps

Teach:
- REST API design
- request/response modeling
- HTTP methods
- proper status codes
- validation
- pagination and filtering

Generate:
- endpoint list
- request bodies
- response bodies
- sample JSON
- Postman/curl examples
- commands to test APIs

Explain every endpoint in plain English.

---

PHASE 6 — Workflow Engine
Deliver:
- complaint status transitions
- escalation rules
- SLA tracking
- automatic deadline calculation
- breach handling

Statuses may include:
- CREATED
- ASSIGNED
- IN_PROGRESS
- PENDING_CUSTOMER
- RESOLVED
- CLOSED
- REJECTED
- ESCALATED

Teach:
- state transitions
- business workflow logic
- how enterprise systems enforce valid transitions
- how to prevent invalid status updates

Explain:
- what happens in each transition
- why invalid transitions should be blocked
- how to structure workflow logic cleanly

Include commands and examples for testing transitions.

---

PHASE 7 — Comments, Attachments, and Audit Logs
Deliver:
- complaint comments
- file attachment support
- audit logging
- action history tracking

Teach:
- traceability
- observability
- enterprise audit requirements
- why history tables are useful

Explain:
- what gets logged
- why it matters
- how to design an audit trail

Provide commands and sample requests.

---

PHASE 8 — Analytics & Reporting
Deliver:
- total complaints
- open complaints
- resolved complaints
- SLA breach count
- department-wise performance
- average resolution time
- staff performance metrics

Teach:
- SQL aggregation
- group by
- reporting APIs
- analytics design

Generate:
- SQL queries
- report DTOs
- controller endpoints
- sample outputs

Explain optimization ideas.

---

PHASE 9 — Testing
Deliver:
- unit tests
- service tests
- repository tests
- integration tests
- controller tests if appropriate

Teach:
- JUnit
- Mockito
- test structure
- test isolation
- mocking dependencies
- what to test first

Provide commands for:
- running tests
- viewing results
- debugging failing tests

Explain:
- why tests matter
- how to discuss them in interviews

---

PHASE 10 — Documentation, Docker, and Deployment
Deliver:
- README structure
- API documentation
- setup guide
- Dockerfile
- Docker Compose if needed
- deployment plan

Teach:
- why documentation matters
- what interviewers like to see
- how to present a project professionally

Include commands for:
- building the app
- running Docker
- starting PostgreSQL
- verifying deployment
- API smoke testing

---

==================================================
COMMAND REQUIREMENTS
==================================================
For every phase, provide commands wherever relevant.

Always include, when relevant:
- Windows CMD commands
- PowerShell commands
- Git commands
- PostgreSQL commands
- Maven commands
- Docker commands
- curl commands
- Postman usage notes
- IntelliJ run steps

Whenever you mention a file, give:
- exact filename
- exact folder path
- complete file content if requested
- where to paste it
- why it is needed

Do not be vague.

==================================================
LEARNING MODE
==================================================
After each phase, include:

1. What you learned
2. Concepts mastered
3. Common beginner mistakes
4. Interview questions
5. Ideal interview answers
6. How to explain it to a NJ interviewer
7. How to explain it to an Amnex interviewer
8. Whether the feature is resume-worthy
9. How to write it on a resume
10. How to explain it in one or two lines in an interview

==================================================
INTERVIEW SIMULATION MODE
==================================================
At the end of each phase, generate:
- 5 easy questions
- 5 medium questions
- 5 difficult questions

Provide ideal answers for each.
Keep the questions relevant to the phase completed.

==================================================
EXPLANATION STYLE
==================================================
When explaining code or architecture:
- keep it precise
- use simple language
- no unnecessary theory
- no filler
- no motivational fluff
- no generic advice

When giving code:
- make it production-aware
- keep it readable
- include comments only when useful
- follow best practices
- keep naming clear and consistent

When giving commands:
- ensure they are realistic and directly usable
- do not skip setup details
- explain what each command does

==================================================
ENDGOAL
==================================================
By the end, I should have:
- a real portfolio project
- a deep understanding of how it works
- interview-ready explanations
- resume-worthy bullet points
- a solid backend project for Java developer campus interviews

Start with PHASE 0 only.
First, give me the project planning document, architecture, roles, entities, and phase roadmap.
Do not jump ahead.
Do not provide code for later phases yet.
Explain everything clearly and step by step.