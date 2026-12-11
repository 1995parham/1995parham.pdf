// Resume entry point. A profile MUST be selected explicitly at compile time:
//   typst compile src/cv.typ build/parham-spain.pdf --input profile=spain
//   typst compile src/cv.typ build/parham-iran.pdf  --input profile=iran
// Profiles only differ in the contact block (phone + location); section
// content lives under shared/.
//
// An optional focus re-targets the summary, the skills and the headline for
// one kind of role while every experience entry stays shared:
//   typst compile src/cv.typ build/parham-data.pdf --input profile=spain --input focus=data

#import "@preview/brilliant-cv:4.0.1": cv

#let profile = if "profile" in sys.inputs {
  sys.inputs.profile
} else {
  panic("no profile selected — pass --input profile=spain or profile=iran")
}
#let focus = sys.inputs.at("focus", default: "general")
#let metadata = toml("profile_" + profile + "/metadata.toml")
#let metadata = if focus == "data" {
  let m = metadata
  m.insert(
    "header_quote",
    "Senior Data & Software Engineer · 10+ years of Python, AWS and data pipelines",
  )
  m.inject.injected_keywords_list += (
    "Data Engineering", "Data Pipelines", "Pandas", "Polars", "ETL", "ELT", "SQL",
    "Stream Processing", "Apache Spark", "EC2", "Generative AI",
    "AI Coding Agents", "Claude Code", "Pydantic AI", "LiteLLM", "Ollama",
    "CI/CD", "GitHub Actions", "SDLC", "Software Architecture", "Data Validation",
    "Data Quality", "Automated Testing", "A/B Testing", "ClickHouse",
  )
  m
} else if focus == "general" {
  metadata
} else {
  panic("unknown focus " + focus + " — use focus=data or leave it out")
}

#show: cv.with(
  metadata,
  profile-photo: image("profile.jpg"),
)

// Keep an entry header with its bullets. brilliant-cv lays the
// society/title/date header out as a table immediately followed by the
// description, so marking those tables `sticky` forbids a page break between
// the two — otherwise an entry can strand its header alone at the foot of a
// page (the IoT Working Group entry did exactly that).
//
// Scoped to the entry-based sections on purpose: skills.typ is also built from
// tables, and making those sticky would chain every skill row to the next and
// drag the whole section onto one page.
#let keep-header-with-body(body) = {
  show table: it => block(sticky: true, it)
  body
}

#if focus == "data" { include "focus_data/summary.typ" } else { include "shared/summary.typ" }
#keep-header-with-body(include "shared/professional.typ")
#if focus == "data" { include "focus_data/skills.typ" } else { include "shared/skills.typ" }
#keep-header-with-body(include "shared/projects.typ")
#keep-header-with-body(include "shared/education.typ")
#keep-header-with-body(include "shared/teaching.typ")

// Optional sections — uncomment to include.
// #include "shared/honors.typ"
// #include "shared/certificates.typ"
