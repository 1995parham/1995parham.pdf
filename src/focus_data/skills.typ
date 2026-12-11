#import "@preview/brilliant-cv:4.0.1": cv-section, cv-skill, cv-skill-tag, cv-skill-with-level

#cv-section("Skills")

// Data-engineering focus: the same rules as shared/skills.typ (defensible in
// an interview, labels of ~14 characters), ordered for data roles.

#cv-skill(
  type: [Languages],
  info: [
    #cv-skill-tag([Python])
    #cv-skill-tag([Go])
    #cv-skill-tag([SQL])
    #cv-skill-tag([Django])
    #cv-skill-tag([FastAPI])
  ],
)

#cv-skill(
  type: [Data Pipelines],
  info: [
    #cv-skill-tag([Airflow])
    #cv-skill-tag([Pandas])
    #cv-skill-tag([Polars])
    #cv-skill-tag([ETL / ELT])
    #cv-skill-tag([Apache Spark])
    #cv-skill-tag([Kafka])
    #cv-skill-tag([NATS])
    #cv-skill-tag([Stream Processing])
  ],
)

#cv-skill(
  type: [Databases],
  info: [
    #cv-skill-tag([PostgreSQL])
    #cv-skill-tag([MongoDB])
    #cv-skill-tag([Redis])
    #cv-skill-tag([ClickHouse])
    #cv-skill-tag([Vector Database])
  ],
)

#cv-skill(
  type: [Testing & Quality],
  info: [
    #cv-skill-tag([Data Validation])
    #cv-skill-tag([A/B Testing])
    #cv-skill-tag([Shadow Testing])
    #cv-skill-tag([Load Testing])
    #cv-skill-tag([End-to-End Tests])
  ],
)

#cv-skill(
  type: [AI & LLMs],
  info: [
    #cv-skill-tag([LLMs])
    #cv-skill-tag([RAG])
    #cv-skill-tag([Pydantic AI])
    #cv-skill-tag([LiteLLM])
    #cv-skill-tag([Ollama])
    #cv-skill-tag([Claude Code])
  ],
)

#cv-skill(
  type: [Cloud],
  info: [
    #cv-skill-tag([AWS])
    #cv-skill-tag([EKS / ECS])
    #cv-skill-tag([Lambda])
    #cv-skill-tag([GCP])
    #cv-skill-tag([Kubernetes])
    #cv-skill-tag([Docker])
    #cv-skill-tag([Terraform])
  ],
)

#cv-skill(
  type: [CI/CD & GitOps],
  info: [
    #cv-skill-tag([GitHub Actions])
    #cv-skill-tag([ArgoCD])
    #cv-skill-tag([Helm])
    #cv-skill-tag([Ansible])
  ],
)

#cv-section("Languages")

#cv-skill-with-level(
  type: [English],
  level: 4,
  info: [Proficient],
)

#cv-skill-with-level(
  type: [Persian],
  level: 5,
  info: [Native],
)
