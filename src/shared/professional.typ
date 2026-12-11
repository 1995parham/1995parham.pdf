#import "@preview/brilliant-cv:4.0.1": (
  cv-entry, cv-entry-continued, cv-entry-start, cv-section,
)

#cv-section("Professional Experience")

// The Nobitex entry was removed on 2026-09-29 at Parham's request: he did not
// want it shown, and three concurrent 2025 roles made the timeline look like an
// error. Its bullets were NOT moved elsewhere — that work happened at Nobitex,
// and reattributing it would be false in a reference check and would corrupt
// this file, which the website and LinkedIn are both reconciled against.
//
// Consequence to know: observability is once again claimed only in skills.typ
// and the OpenTelemetry bullet below. Do not let a cover letter claim more than
// that — the Elastic letter already overreached on exactly this.

// Held concurrently with Baly through Dec 2025, hence the part-time note —
// an unexplained overlap reads as an error to a recruiter.
#cv-entry(
  title: [Senior Software Engineer (part-time until Dec 2025)],
  society: [AveeHealth --- Canadian digital-health startup],
  date: [Jan 2025 -- Present],
  // Kept short: the location column is date_width (3.4cm), and
  // "Vancouver, B.C. (Remote)" wraps and pushes the date onto a third line.
  location: [Remote --- Canada],
  description: list(
    [Spearheaded the development of a new doctors panel using *Python* and *Vue*, successfully migrating users from the old system without disruption.],
    [Managed the end-to-end development lifecycle, from technical design to containerized deployment with Docker.],
    [Ran the platform on *AWS*, operating managed *EKS* clusters and *ECS* for containerized workloads.],
    [Architected and implemented the Django database models, overcoming the project's most significant technical challenge to ensure data integrity and system functionality.],
    [Built an AI-powered transcription pipeline using *Deepgram*, *RAG*, and *Pydantic AI* to transcribe doctor-patient sessions and generate structured SOAP (Subjective, Objective, Assessment, Plan) notes.],
  ),
  tags: ("Python", "Django", "Vue", "Docker", "AWS", "EKS", "RAG"),
)

// Baly is the Iraqi ride-hailing super app, founded in 2021 (Bloomberg called
// it three months old on 2022-01-28) and built on Snapp!'s stack. Parham gave
// the title (Software Engineer) and the dates on 2026-12-10. The bullets are
// his Baly work from the vault's Baly notes: GitOps (Argo CD, GitLab CI), model
// serving (Vidente on Triton), dispatching (Golchin, Colony, Garage, Murche,
// Sheyda), the messaging layer (Herald, Kalagh, Pushman, Heliograph, mast),
// the data-team streams (Puente), the Bitnami rebuild, chat moderation, the AI
// offering platform and the product work. The location is the headquarters,
// the UAE.
#cv-entry(
  title: [Software Engineer],
  society: [Baly --- Iraq's leading ride-hailing super app],
  date: [Nov 2021 -- Dec 2025],
  location: [Remote --- UAE],
  description: list(
    [Owned the team's *GitOps* pipeline: two *Argo CD* instances on *OpenShift (OKD)* and the *GitLab CI* builds behind every service.],
    [Served ML models with *Triton Inference Server*: *Vidente* scores drivers for every ride with tree models, rolled out as A/B tests.],
    [Owned *Golchin*, which offers every ride to drivers, ranking nearby drivers over *NATS* and *RabbitMQ*.],
    [Owned *Herald*, which delivers ride events to the apps over *MQTT* (*EMQX*), *Valkey*-backed polling, and push.],
    [Owned the messaging layer: *NATS JetStream*, *Kalagh* (ride pushes), and *Pushman* (iOS *Live Activity* via *APNs*).],
    [Took over *Colony* (driver locations by *H3* hexagon), *Garage*, and *Murche*, cutting Murche's p99 from 80 ms to 10 ms.],
    [Took over *Sheyda*, which map-matches driver locations and feeds the ETA traffic pipeline on *Kafka*.],
    [Built *Puente*, a *NATS JetStream* to *Kafka* bridge with *Avro* and Schema Registry, and other event streams for the data team.],
    [Owned *Heliograph*, the in-app driver-passenger voice call over *WebRTC* with signaling over MQTT.],
    [Wrote *mast*, an open-source *Go* *MQTT* broker on *NATS JetStream* with a *Raft* quorum; it serves Baly Egypt.],
    [Rebuilt Baly's *Bitnami* images (Redis, RabbitMQ, MariaDB) from source after Bitnami ended its free catalog.],
    [Designed Iraqi Arabic chat moderation: a word list blocks 212 abusive terms in 20 µs; *OpenAI* checks only ambiguous words.],
    [Building the *AI offering platform* that will serve the data science team's ride-offering model.],
    [Worked closely with the product team to turn dispatching and messaging requirements into releases.],
  ),
  tags: ("Go", "Argo CD", "GitOps", "Triton", "NATS", "Kafka", "MQTT", "EMQX", "Redis", "WebRTC", "AI"),
)

// The descriptor exists because Snapp! means nothing to a
// European reviewer. The scale figure is the point: it lets "300k messages/sec"
// below be read as consumer-platform scale rather than an isolated number.
#cv-entry-start(
  society: [Snapp! --- Iran's largest ride-hailing platform, 50M+ users],
  location: [Tehran, Iran],
)

#cv-entry-continued(
  title: [Senior Cloud Engineer],
  date: [Oct 2020 -- Oct 2021],
  description: list(
    [Led the design and implementation of a company-wide cloud platform, progressing to lead engineer for platform architecture.],
    [Engineered Kubernetes operators (CRDs) to automate ArgoCD authentication and authorization.],
    [Led the design of a scalable microservice architecture for a high-volume delivery application, leveraging *NATS* to handle over 300k messages/sec.],
    [Implemented *KServe* and *Knative* on *Kubernetes* to build ML pipelines, reducing resource consumption and boosting data gathering by 10%.],
    [Built a *Python* / *FastAPI* serving layer for the data science team, exposing their models as production HTTP APIs and enabling self-service deployment from notebook to platform.],
    [Deployed an *Ollama* cluster to host local LLM models and integrated *LiteLLM* to distribute load between local and third-party services.],
    [Replaced legacy cron jobs with *Airflow* for periodic data processing, enhancing platform reliability with improved monitoring and re-run capabilities.],
    [Deployed and managed Kafka on Kubernetes using the *Strimzi* operator.],
    [Mentored engineering teams on best practices for messaging systems, including NATS.],
    [Improved Central Messaging Queue uptime by 5% by creating a unified client SDK.],
    // The three bullets below were taken from Parham's own LinkedIn description
    // of this period, not invented, when the Nobitex entry was removed. They are
    // Snapp work by his own account.
    [Implemented monitoring and alerting for real-time application observability using *OpenTelemetry*.],
    [Deployed *RabbitMQ* and *Redis* on *Kubernetes* through their operators and custom resources.],
    [Sharded the chat-message *MongoDB* cluster, cutting response time by 50%.],
  ),
  tags: ("Kubernetes", "ArgoCD", "NATS", "OpenTelemetry", "KServe", "Airflow", "Kafka", "Strimzi"),
)

#cv-entry-continued(
  title: [Software Engineer (Shared Services Team)],
  date: [Jan 2019 -- Oct 2020],
  description: list(
    [Optimized critical legacy applications (written in PHP) by migrating them to a modern platform and cloud infrastructure, increasing availability by 20% and facilitating faster rollout of new functionalities.],
    [Developed a *real-time stream processing* service to dynamically adjust pricing and balance demand and supply, resulting in a 5% increase in the number of accepted rides.],
    [Developed and maintained backend services in *Golang* to ensure high *performance* and *reliability* for real-time order processing and *delivery tracking*.],
  ),
  tags: ("Golang", "Stream Processing", "PHP migration"),
)

#cv-entry(
  title: [Software Architect],
  society: [IoT Working Group, Amirkabir University of Technology],
  date: [Jan 2017 -- Jan 2019],
  location: [Tehran, Iran],
  description: list(
    [*Grant Funding*: Secured and managed a \~\$30,000 (100M Toman) university research grant to establish the IoT laboratory and launch pilot projects.],
    [*Low-Level Protocol Design*: Engineered a custom Reliable Layer-2 Transport Protocol (implementing Stop-and-Wait ARQ with Retry logic) on top of raw NRF radio modules to ensure guaranteed packet delivery in noisy environments.],
    [Extended the open-source *IoT platform Mainflux* with *microservices* in *Python* and *Golang* that integrate sensors, actuators, and gateways for environmental monitoring.],
  ),
  tags: ("IoT", "Mainflux", "Microservices", "Embedded"),
)

// Nahalco and Avidnet, part-time roles held during the B.Sc. (2013--2017),
// were removed on 2026-12-10 and 2026-12-11 at Parham's request, to make
// room for the Baly entry.
