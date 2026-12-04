# Entity Relationship Diagram

```mermaid
erDiagram
    DEPT ||--o{ TEACHER : has

    DEPT {
        INT id PK
        VARCHAR dept_name
    }

    TEACHER {
        INT id PK
        VARCHAR name
        INT dept_id FK
    }
```

**Relationship:** One department can have zero or many teachers. Each teacher references one department through `teacher.dept_id` (nullable in this schema).
