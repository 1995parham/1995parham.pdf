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

// Held concurrently with Baly through Dec 2025. The "part-time until Dec
// 2025" note that explained the overlap was removed on 2026-12-11 at Parham's
// request, so be ready to explain the 2025 overlap in a screening call.
#cv-entry(
  title: [Senior Software Engineer],
  society: [AveeHealth --- Canadian digital-health company],
  date: [Jan 2025 -- Present],
  // Kept short: the location column is date_width (3.4cm), and
  // "Vancouver, B.C. (Remote)" wraps and pushes the date onto a third line.
  location: [Remote --- Canada],
  description: list(
    [Spearheaded the development of a new doctors panel using *Python* and *Vue*, successfully migrating users from the old system without disruption.],
    [Managed the full software development lifecycle (*SDLC*), from technical design and testing to containerized deployment with *Docker*.],
    [Ran the platform on *AWS*, operating managed *EKS* clusters and *ECS* for containerized workloads.],
    [Architected and implemented the Django database models, overcoming the project's most significant technical challenge to ensure data integrity and system functionality.],
    [Built an AI-powered transcription pipeline using *Deepgram*, *RAG*, and *Pydantic AI* to transcribe doctor-patient sessions and generate structured SOAP (Subjective, Objective, Assessment, Plan) notes.],
  ),
  tags: ("Python", "Django", "Vue", "Docker", "AWS", "EKS", "RAG"),
)

// Baly is a ride-hailing super app in Iraq, Lebanon, Syria and Egypt; the
// entry names no country, at Parham's request on 2026-12-11. It was founded in
// 2021 (Bloomberg called it three months old on 2022-01-28) and is built on
// Snapp!'s stack. Parham gave the dates on 2026-12-10 and the title on
// 2026-12-11: Principal Software Engineer (first given as Software Engineer).
// The model-serving bullet's data validation is Parham's word (2026-12-11);
// the shadow models, A/B tests, ClickHouse features and the 750 requests/sec
// load test are in the vault's Vidente note. The bullets are
// his Baly work from the vault's Baly notes, written as what each piece does
// rather than by Baly's internal service names (Parham, 2026-12-11): GitOps,
// model serving (Vidente on Triton), dispatching (Golchin), event delivery
// (Herald), driver location (Colony, Garage, Murche), streams to Kafka
// (Puente, Sheyda), mast, calls and Live Activity (Heliograph, Pushman), chat
// moderation, the Bitnami rebuild and the AI offering platform. The location
// is the headquarters, the UAE.
#cv-entry(
  title: [Principal Software Engineer],
  society: [Baly --- ride-hailing super app],
  date: [Nov 2021 -- Dec 2025],
  location: [Remote --- UAE],
  description: list(
    [Ran *GitOps* delivery for more than a dozen production services on *AWS* (*EKS*, *EC2*, *NLB* and *ALB*): *Argo CD* and *GitLab CI*, from commit to rollout.],
    [Put the AI offering platform's ML models into production on *Triton Inference Server*, ranking drivers for every ride, with features fed live from *NATS* and *ClickHouse*: validated the input data, compared models in shadow mode and *A/B tests*, and load-tested serving to 750 requests/sec.],
    [Owned the dispatching engine that offers each ride to the best nearby drivers; retired an unused matching mode.],
    [Owned real-time delivery of ride events to driver and passenger apps over *MQTT*, polling, and push, on *NATS JetStream*.],
    [Took over driver-location services (*H3* geospatial search, availability, live tracking); tracking p99 from 80 to 10 ms.],
    [Built streaming pipelines from *NATS* to *Kafka* with *Avro* and Schema Registry for the data team's analytics and ETA models.],
    [Wrote an open-source *MQTT* broker in *Go* on *NATS JetStream* with *Raft* consensus; it now runs Baly's Egypt market.],
    [Owned in-app voice calls over *WebRTC* and iOS *Live Activity* updates through *APNs*.],
    [Designed moderation of abusive chat in Iraqi Arabic: word matching in 20 µs, with an *LLM* only for ambiguous words.],
    [Rebuilt the company's base images (*Redis*, *RabbitMQ*, *MariaDB*) from source when Bitnami ended its free catalog.],
    [Partnered with product and data science; now building the *AI platform* for the next ride-offering model.],
  ),
  tags: ("Go", "AWS", "EKS", "Argo CD", "GitOps", "Triton", "NATS", "Kafka", "MQTT", "Redis", "WebRTC", "LLM"),
)

// The descriptor exists because Snapp! means nothing to a
// European reviewer. The scale figure is the point: it lets "300k messages/sec"
// below be read as consumer-platform scale rather than an isolated number.
#cv-entry-start(
  society: [Snapp! --- ride-hailing super app with 50M+ users],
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
