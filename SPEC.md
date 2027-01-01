# AI4JVM Site Specification

AI4JVM is a curated guide to the Java AI ecosystem — a single-page website covering agent frameworks, inference engines, code assistants, key people, and learning resources.

## Guidelines

- Validate accuracy with recent web information
- **Project activity:** When researching or reviewing projects, check how active they are (recent commits, releases, maintainer responsiveness). If a project is abandoned but still useful (e.g. stable library with no need for updates), keep it but add a note like `⚠️ No longer actively maintained` in its description. If a project is abandoned and no longer useful (e.g. outdated, superseded, or broken), remove it from the site.

## SEO

### Head & Meta
- **Title tag:** "AI4JVM — Java AI Frameworks, LLM Inference & JVM Tools" — keep under 60 characters so it isn't truncated in search results
- **Meta description:** "The curated guide to AI on the JVM — compare Java AI agent frameworks (Spring AI, LangChain4j, Koog), run LLMs locally, and find MCP tools and resources." — keep between 150 and 160 characters
- **Canonical URL:** `https://ai4jvm.com/`
- Keep Open Graph and Twitter Card meta tags in sync with the title/description above
- `<meta charset>` must appear within the first 1024 bytes of the document, so it comes first in `<head>`; the Google Analytics tag goes last, just before `</head>`
- **Theme color:** `<meta name="theme-color" content="#111113">` matching the page background
- `<meta name="robots" content="index, follow, max-image-preview:large">` (the `max-image-preview:large` directive lets Google show the full-size `og-image.png` in search result previews instead of a small thumbnail) and `<meta name="author" content="James Ward">`
- `og:image:type` (`image/png`) alongside the existing `og:image` dimensions/alt tags; `twitter:site` (`@_jamesward`) and `twitter:image:alt` alongside the existing Twitter Card tags

### Structured Data (JSON-LD)
- Include `WebSite` schema with `@id`, `inLanguage`, `publisher`, and an `about` list naming the site's core topics (Java, Kotlin, JVM, AI, LLMs, MCP)
- Include a `CollectionPage` schema referencing the `WebSite` via `isPartOf`, with `dateModified` kept in sync with `sitemap.xml`'s `<lastmod>`
- Include one `ItemList` schema per catalog section — Agent Frameworks & Libraries, Java with Code Assistants, Inference & Training, and People to Follow — enumerating every card as a `ListItem` with name, url, and position. People entries wrap a nested `Person`. This helps search engines understand the site as a directory and surface it for "Java AI frameworks" queries.
- Every `ItemList` must stay in sync with the cards actually rendered in its section
- Add a `FAQPage` schema for the FAQ section (see below). Note: Google retired FAQ rich results in Search as of May 2026, so this no longer produces a Google SERP snippet — keep it anyway, since other search engines and AI answer engines/crawlers still consume `FAQPage` data for citations.

### Heading Hierarchy
- `<h1>`: One per page (the hero title) — must contain the primary keyword "Java", and either the literal "AI" or its spelled-out form "Artificial Intelligence" (as in the Hero title)
- `<h2>`: One per major section (News, Agent Frameworks & Libraries, Java with Code Assistants, Inference & Training, People to Follow, FAQ, Resources)
- `<h3>`: Individual cards/items within sections, including person names in the People section
- Never skip a heading level — headings must descend sequentially (an `<h4>` directly under an `<h2>` is an accessibility violation)
- The News section must use `<h2>` (not `<h3>`) for its heading

### Section Introductions
Each major content section (`<section>`) should have a 1–2 sentence introduction paragraph below its `<h2>` heading. These intro paragraphs provide keyword-rich body text for search engines and context for users. Examples:
- **News:** "Latest news and releases from across the Java AI ecosystem — new framework versions, MCP updates, and inference engines."
- **Agent Frameworks & Libraries:** "Open-source frameworks and SDKs for building AI-powered applications on the JVM — from full agent platforms to Model Context Protocol implementations."
- **Java with Code Assistants:** "Technologies that supercharge Java development when paired with AI code assistants — from MCP servers that give agents live Javadoc access, to reusable skill packages and IDE integrations."
- **Inference & Training:** "Run models, train classifiers, and do ML inference directly on the JVM — no Python required."
- **People to Follow:** "Key voices at the intersection of Java and AI."
- **Resources:** "Talks, tutorials, books, and communities for learning AI development on the JVM."

### FAQ Section
Add a FAQ section before the Resources section. This targets long-tail search queries. Use `<h2>FAQ</h2>` heading and render as an accordion or simple Q&A list. Each Q&A pair should also be included in FAQPage structured data. The first mention of a framework/tool name in each answer should link to that item's card (`<a href="#card-id">`, see the anchor ids required in Site Structure) for internal linking — this doubles as keyword-relevant, crawlable navigation between the FAQ and the catalog.

Questions and answers:
- **"What is the best Java framework for building AI agents?"** — "The most popular choices are Spring AI and LangChain4j. Spring AI is ideal if you're already in the Spring ecosystem, offering portable abstractions across 20+ model providers. LangChain4j provides a standalone library with three levels of abstraction, from low-level prompts to high-level AI Services. Other options include Google ADK for Java, Embabel, Akka Agents, and Koog, which now ships idiomatic Java APIs alongside its original Kotlin DSL — each with different strengths for specific use cases."
- **"Can Java run LLMs locally?"** — "Yes. Projects like Jlama and jitLLM run Llama, Mistral, and other models directly on the JVM. Jlama uses Java's Vector API for SIMD-accelerated inference on CPU, while jitLLM leverages TornadoVM for GPU acceleration. For production deployments, ONNX Runtime Java supports hardware-accelerated inference across CUDA, DirectML, and CoreML."
- **"What is MCP and how does it work with Java?"** — "The Model Context Protocol (MCP) is an open standard that lets AI assistants interact with external tools and data sources. The official MCP Java SDK, maintained by the Spring AI team, provides both client and server implementations with sync/async support and multiple transports (STDIO, Streamable HTTP; SSE deprecated as of 2.0). Helidon MCP and several frameworks also offer MCP support."
- **"Is Kotlin supported by Java AI frameworks?"** — "Yes. Most Java AI frameworks run on any JVM language. Embabel is written in Kotlin with full Java interop, Koog from JetBrains now offers idiomatic APIs for both Kotlin and Java, and Tracy provides AI observability for Kotlin. LangChain4j and Spring AI work seamlessly from Kotlin code."

### Sitemap
- `sitemap.xml` must have `<lastmod>` updated whenever `index.html` content changes
- Keep `<changefreq>weekly</changefreq>` and `<priority>1.0</priority>`

### Robots.txt
- Keep `Allow: /` and `Sitemap:` directive for the default `User-agent: *` group
- Keep the `Content-Signal: search=yes, ai-input=yes, ai-train=yes` directive on the default group — AI4JVM is a public directory meant to be read, indexed, and cited by AI agents
- Keep explicit `Allow: /` groups for named AI crawlers/assistants (GPTBot, ChatGPT-User, OAI-SearchBot, ClaudeBot, Claude-User, Claude-SearchBot, anthropic-ai, PerplexityBot, Perplexity-User, Google-Extended, Applebot-Extended, CCBot, Amazonbot, Bytespider, meta-externalagent)

### Agent Friendliness
- Maintain `/llms.txt` (per the [llms.txt spec](https://llmstxt.org)) as a plain-Markdown summary of the site: H1 title, one-line blockquote summary matching the meta description, a short description paragraph, and an H2 "Sections" list linking each `<section id>` anchor with a one-sentence summary matching its section intro paragraph
- Maintain `/llms-full.txt` as the complete site content in plain Markdown — every section, every card with its description and links, and the full FAQ. Agents that need the whole directory fetch this instead of parsing `index.html`. Regenerate it whenever site content changes.
- Keep `llms.txt`'s section list in sync with `index.html`'s `<h2>` sections (see Heading Hierarchy above)
- `index.html`'s `<head>` links to both via `<link rel="alternate" type="text/markdown">`
- Publish `/feed.xml`, an RSS 2.0 feed of the News list: one item per news item with its title, link (also the `guid`), date as `pubDate`, and description. `.factory/feed.py` generates it from `index.html`'s News section; `check-site.py` fails when it is out of date. `index.html`'s `<head>` links to it via `<link rel="alternate" type="application/rss+xml" href="/feed.xml">`

### Performance
- No web fonts — use the system font stack only (avoids render-blocking font requests). The stacks name Inter (body) and IBM Plex Sans (headings) first so they are used when installed locally, but never download them
- All images (GitHub avatars) must have explicit `width`/`height`, `loading="lazy"`, and `decoding="async"`, and request a small size via GitHub's avatar sizing parameter (e.g. `?v=4&s=96`) rather than the full-resolution image
- `<link rel="preconnect">` for third-party origins the page actually loads from (GitHub avatars, Google Tag Manager, the Google Analytics collection endpoint), with a `dns-prefetch` fallback for the avatar and analytics origins
- The Google Analytics tag is the last thing in `<head>` so it never delays parsing of the title, meta, and inline CSS
- CSS stays inline in a single `<style>` block (no build step, no extra request); no unused CSS
- The inline `<style>` block comes before the JSON-LD structured data scripts in `<head>`, so the parser reaches CSS before the (larger, growing) structured-data payload
- News list items use `content-visibility: auto` to reduce off-screen layout/paint cost, matching the card/person pattern

## Site Structure

- Single `index.html` file (HTML + inline CSS + one inline `<script>` at the end of `<body>`, no build step)
- Dark theme with card-based layout
- Sticky nav, full-width hero with a WebGL background, then content sections
- Responsive: cards collapse to single column on mobile
- Preserve the ordering in this spec
- Any card referenced by name from FAQ copy or other section's prose must have a stable `id` (kebab-case slug of its name, e.g. `id="spring-ai"`) on its `.card` div, so it can be deep-linked with `#anchor` from elsewhere on the page

## Visual Design

- Warm dark theme: neutral near-black background (`#111113`, not blue-tinted), card surfaces (`#1f1f23`), warm gold accent (`#c9a05c`), dusty blue links (`#8aaccc`)
- Section titles sit above a 1px rule; there are no separate dividers between sections
- Card, people, and resource grids use a 1px-gap "spreadsheet" layout: cells share hairline borders inside one rounded outer border. Cells lighten slightly on hover
- Badge types use muted, distinct colors: `badge-framework` (steel blue), `badge-inference` (amber), `badge-assistant` (violet), `badge-resource` (sage), `badge-video` (rose)
- Java Champion badge uses gold-on-dark-gold styling to match the accent
- Where possible use icons for links - for blog or other use a world / www icon. don't use text labels.
- In a given section, use different colors for different badge types.
- A subtle SVG noise texture overlays the page at low opacity for tactile depth

### Interactivity
- **Hero background:** a full-width WebGL "scream-wave" shader on a canvas behind the hero text at 45% opacity, recolored to the gold/amber palette and cycling calm → build → scream → collapse on a 7-second loop. It pauses when the hero is off screen or the tab is hidden, draws a single still frame under `prefers-reduced-motion`, and the page works unchanged without WebGL
- **Scroll reveal:** cards, people, news items, FAQ items, and section headings fade and slide in as they enter the viewport (IntersectionObserver), with a short stagger between items revealed together. Elements already in the viewport at load are shown at once, so the fade never delays Largest Contentful Paint. Disabled under `prefers-reduced-motion`; without JavaScript everything is visible
- **Framework filters:** a search box and type chips (All / Framework / SDK / Library, matching the badge text) above the Agent Frameworks & Libraries grid filter its cards in place, with a "no matches" message when nothing matches. Active chip uses the gold accent

### Link Affordance
- **Clickable cards:** If a card has a single primary destination (e.g. resource cards with one link), make the entire card an `<a>` tag so clicking anywhere on the card navigates. Keep secondary icon links overlaid on top.
- **Card titles as links:** For cards with multiple links (frameworks, tools), make the card `h3` title a clickable link to the primary resource (docs or website). Style title links with an underline on hover.
- **News links:** Underline news item links so they're visually distinct from surrounding text.
- **Inline text links:** Any link within body text or descriptions should be underlined.
- **Don't mislead:** Only clickable cards (`a.card`) turn their title gold on hover. Non-clickable cards get only the subtle background change.

## Hero

- Title: "Java meets **Artificial Intelligence**" — "Artificial Intelligence" in an `<em>` with a slow gold shimmer gradient (static under `prefers-reduced-motion`)
- Left-aligned, over the WebGL background described in Interactivity
- Subtitle: "The curated guide to AI on the JVM — compare agent frameworks, inference engines, code assistants, and find the people and resources shaping the Java AI ecosystem."

---

## News

Latest headlines about the Java AI ecosystem. Each item has a link and brief description.
Note: Order by date, newest first. Don't show news older than 3 months (by the item's own date); an item dated exactly 3 months ago stays until the next day.
Note: No duplicates or overlapping items. Each of these gets at most one item, the newest:
- a project's releases: one item for its latest release (for example one Spring AI release), whether
  it is a GitHub release, a blog announcement or both, and whether it is a stable release, a
  milestone or an RC. A new release replaces the older item; it isn't added next to it.
- a recurring series: InfoQ's Java news roundups, the monthly Azul/Payara release posts, numbered
  rounds of the same benchmark, Quarkus Insights episodes, and the like.
- a multi-part article: one item for the series, linking the newest part and saying how many
  parts there are.
- the same news from several sources (a GitHub release and its blog post, an announcement and its
  foojay or InfoQ coverage): keep the most informative source.
- a follow-up article on a project or feature that already has an item (a deep dive after its
  announcement): keep one item, the more informative of the two.
Note: A recurring series' newest part replaces the older one only when it covers Java AI; an
off-topic part (a roundup with no AI project in it) gets no item and leaves the older item in place.
Note: Articles about using AI coding assistants on Java code count as Java AI news only when they
are Java-specific (a Java build, tool, IDE or library is central to them). General advice on
reviewing or trusting AI-written code gets no item.
Note: Every item starts with its own date, the release's or the article's publication date as the page itself shows it, in the form `Nov 4, 2026`, then a colon and the link. The published item shows the same date.

- Jan 1, 2027: https://camel.apache.org/blog/2027/01/2026-numbers/
- Dec 30, 2026: https://github.com/langgraph4j/langgraph4j/releases/tag/v1.9.17
- Dec 30, 2026: https://github.com/openai/openai-java/releases/tag/v5.13.0
- Dec 30, 2026: https://docs.langchain4j.dev/blog/langchain4j-1-26/
- Dec 30, 2026: https://camel.apache.org/blog/2026/12/taming-camel-agents/
- Dec 29, 2026: https://spring.io/blog/2026/12/29/this-year-in-spring-december-29th-2026
- Dec 29, 2026: https://github.com/deepjavalibrary/djl/releases/tag/v0.42.0
- Dec 29, 2026: https://foojay.io/today/tornadovm-ai-connector-docs-and-examples-inside-claude-chatgpt-grok/
- Dec 28, 2026: https://www.infoq.com/news/2026/12/java-news-roundup-dec21-2026/
- Dec 25, 2026: https://camel.apache.org/blog/2026/12/stackoverflow-review/
- Dec 23, 2026: https://github.com/JetBrains/koog/releases/tag/1.5.0
- Dec 23, 2026: https://github.com/embabel/embabel-agent/releases/tag/v1.5.6
- Dec 23, 2026: https://github.com/googleapis/mcp-toolbox-sdk-java/releases/tag/v1.1.0
- Dec 23, 2026: https://github.com/akka/akka-sdk/releases/tag/v3.8.0-M1
- Dec 22, 2026: https://github.com/anthropics/anthropic-sdk-java/releases/tag/v3.27.0
- Dec 21, 2026: https://foojay.io/today/a2a-in-action-agents-from-three-teams-vet-one-dependency/
- Dec 20, 2026: https://github.com/beehive-lab/TornadoVM/releases/tag/v8.3.1
- Dec 19, 2026: https://foojay.io/today/ai-guardrails-jvm-projects/
- Dec 18, 2026: https://spring.io/blog/2026/12/18/spring-ai-2-1-1-and-2-0-4-available-now
- Dec 18, 2026: https://github.com/google/adk-java/releases/tag/v2.0.1
- Dec 18, 2026: https://github.com/google/adk-kotlin/releases/tag/v2.2.0
- Dec 18, 2026: https://github.com/googleapis/java-genai/releases/tag/v2.12.0
- Dec 17, 2026: https://spring.io/blog/2026/12/17/spring-ai-agent-meets-a2a
- Dec 17, 2026: https://foojay.io/today/btrace-3-rebuilt-with-coding-agents/
- Dec 17, 2026: https://github.com/a2aproject/a2a-java/releases/tag/v1.6.0.Final
- Dec 17, 2026: https://spring.io/blog/2026/12/17/spring-tools-for-all-your-agents
- Dec 16, 2026: https://github.com/helidon-io/helidon/releases/tag/4.5.8
- Dec 15, 2026: https://langchain4j.github.io/langchain4j-cdi/posts/langchain4j-cdi-1-6-0-released/
- Dec 14, 2026: https://www.infoq.com/news/2026/12/netflix-ja-java-module-toolchain/
- Dec 13, 2026: https://github.com/quarkiverse/quarkus-langchain4j/releases/tag/2.1.0.CR1
- Dec 10, 2026: https://github.com/modelcontextprotocol/java-sdk/releases/tag/v2.2.1
- Dec 10, 2026: https://foojay.io/today/build-enforced-rules-for-ai-written-java/
- Dec 9, 2026: https://camel.apache.org/blog/2026/12/camel-local-model-benchmark-round-5/
- Dec 9, 2026: https://foojay.io/today/you-dont-need-python-for-ai-in-java/
- Dec 9, 2026: https://foojay.io/today/verifying-java-security-fixes-with-local-ai/
- Dec 8, 2026: https://camel.apache.org/blog/2026/12/let-there-be-chaos/
- Dec 7, 2026: https://github.com/agentscope-ai/agentscope-java/releases/tag/v2.1.0-beta2
- Dec 7, 2026: https://quarkus.io/blog/quarkus-insights-271-garbage-in-insight-out-document-intelligence-for-ai-infused-java-apps/
- Dec 6, 2026: https://github.com/quarkiverse/quarkus-flow/releases/tag/2.0.0-CR1
- Dec 3, 2026: https://camel.apache.org/blog/2026/12/camel424-whatsnew/
- Dec 3, 2026: https://spring.io/blog/2026/12/03/spring-ai-agent-announcement
- Nov 30, 2026: https://spring.io/blog/2026/11/30/spring-ai-chat-memory-to-session-api
- Nov 30, 2026: https://quarkus.io/blog/context-compaction/
- Nov 29, 2026: https://inside.java/2026/11/29/jvm-memory-debugging/
- Nov 29, 2026: https://github.com/alibaba/spring-ai-alibaba/releases/tag/v2.1.0.1
- Nov 27, 2026: https://foojay.io/today/building-token-budgets-for-spring-ai-the-problems-i-didnt-expect/
- Nov 26, 2026: https://spring.io/blog/2026/11/26/spring-ai-decision-models-guardrails-judges
- Nov 26, 2026: https://inside.java/podcast/76/
- Nov 24, 2026: https://spring.io/blog/2026/11/24/spring-ai-tool-call-confirmation-park-resume
- Nov 24, 2026: https://foojay.io/today/evaluating-java-ai-agents-with-harness-evals/
- Nov 19, 2026: https://foojay.io/today/agent-tool-calls-run-twice/
- Nov 17, 2026: https://quarkus.io/blog/ai-root-cause-analysis-deep-dive/
- Nov 11, 2026: https://github.com/micronaut-projects/micronaut-langchain4j/releases/tag/v2.4.0
- Nov 11, 2026: https://foojay.io/today/java-ai-agent-mysql-rest-service-cancellations/
- Nov 8, 2026: https://inside.java/2026/11/08/devoxxbelgium-java-next-programming-models/
- Nov 4, 2026: https://quarkus.io/blog/agentic-pr-reviewer/
- Nov 3, 2026: https://camel.apache.org/blog/2026/11/camel-document-ingestion-rag/
- Oct 23, 2026: https://camel.apache.org/blog/2026/10/agentic-rag-apache-camel/
- Oct 12, 2026: https://camel.apache.org/blog/2026/10/camel-mcp-talk-to-your-crm/
- Oct 2, 2026: https://camel.apache.org/blog/2026/10/semantic-agent-routing/

---

## Agent Frameworks & Libraries

### Spring AI
- **Badge:** Framework
- **Description:** The Spring ecosystem's official AI framework. Portable abstractions across 20+ model providers, tool calling, RAG, chat memory, vector stores, and MCP support. Built by the Spring team at Broadcom.
- **Links:** [Docs](https://spring.io/projects/spring-ai/) · [GitHub](https://github.com/spring-projects/spring-ai) · [Overview](https://spring.io/ai/)

### LangChain4j
- **Badge:** Framework
- **Description:** The most popular Java LLM library. Unified API across 20+ LLM providers and 20+ embedding stores. Three levels of abstraction from low-level prompts to high-level AI Services. Supports RAG, tool calling, MCP, and agents.
- **Links:** [Docs](https://docs.langchain4j.dev/) · [GitHub](https://github.com/langchain4j/langchain4j)

### Embabel
- **Badge:** Framework
- **Description:** Created by Rod Johnson (Spring Framework creator). JVM agent framework using Goal-Oriented Action Planning (GOAP) for dynamic replanning. Strongly typed, Spring-integrated, MCP support. Written in Kotlin with full Java interop.
- **Links:** [GitHub](https://github.com/embabel/embabel-agent) · [Blog](https://medium.com/@springrod/embabel-a-new-agent-platform-for-the-jvm-1c83402e0014)

### Google ADK for Java
- **Badge:** Framework
- **Description:** Google's Agent Development Kit — code-first Java toolkit for building, evaluating, and deploying AI agents. Supports Gemini natively plus third-party models via LangChain4j integration. A2A protocol for agent-to-agent communication.
- **Links:** [Docs](https://google.github.io/adk-docs/get-started/java/) · [GitHub](https://github.com/google/adk-java) · [Codelab](https://codelabs.developers.google.com/adk-java-getting-started)

### Quarkus LangChain4j
- **Badge:** Framework
- **Description:** Enterprise-grade Quarkus extension for LangChain4j. Native compilation with GraalVM, built-in observability (metrics, tracing, auditing), and Dev UI tooling. Maintained by Red Hat & IBM.
- **Links:** [Docs](https://docs.quarkiverse.io/quarkus-langchain4j/dev/index.html) · [GitHub](https://github.com/quarkiverse/quarkus-langchain4j)

### Helidon LangChain4j
- **Badge:** Framework
- **Description:** Oracle's Helidon framework integration with LangChain4j. Declarative AI Services via Helidon Inject, build-time code generation for GraalVM native images, streaming chat over Java Streams, guardrails, built-in metrics, and agentic support (workflows and dynamic agents). Runs on virtual threads.
- **Links:** [Docs](https://helidon.io/docs/v4/se/ai/langchain4j/langchain4j) · [GitHub](https://github.com/helidon-io/helidon-examples/tree/helidon-4.x/examples/integrations/langchain4j)

### Helidon MCP
- **Badge:** Framework
- **Description:** Helidon's Model Context Protocol server and client implementation. Declarative and imperative APIs for building MCP servers with tools, resources, and prompts. Streamable HTTP and SSE transports, virtual threads, build-time processing. From Oracle's Helidon team.
- **Links:** [Docs](https://helidon.io/docs/v4/se/ai/mcp) · [GitHub](https://github.com/helidon-io/helidon-mcp)

### Micronaut MCP
- **Badge:** Framework
- **Description:** Official Micronaut module for building Model Context Protocol servers and clients. STDIO and Streamable HTTP transports, annotation and factory-based tools/prompts/resources, a LangChain4j-backed client option, and GraalVM native image support. Maintained by the Micronaut project team.
- **Links:** [Docs](https://micronaut-projects.github.io/micronaut-mcp/latest/guide/) · [GitHub](https://github.com/micronaut-projects/micronaut-mcp)

### Micronaut LangChain4j
- **Badge:** Framework
- **Description:** Official Micronaut integration for LangChain4j. Compile-time-generated AI services with modules for OpenAI, Anthropic, Azure, Bedrock, Google AI, and Mistral, plus embedding stores for PostgreSQL, Redis, MongoDB, Elasticsearch, Neo4j, Chroma, and Qdrant. Version 2.4.0 adds structured outputs from Micronaut JSON Schema, async and reactive AI services, MCP client tools, supervisor agents and Micrometer metrics.
- **Links:** [Docs](https://micronaut-projects.github.io/micronaut-langchain4j/latest/guide/) · [GitHub](https://github.com/micronaut-projects/micronaut-langchain4j)

### LangChain4j-CDI
- **Badge:** Framework
- **Description:** CDI extension for LangChain4j (part of the LangChain4j project) that brings AI services to Jakarta EE and MicroProfile applications. Inject AI services as CDI beans with `@RegisterAIService`, configure via MicroProfile Config, and add resilience with Fault Tolerance. Supports Quarkus, Helidon, WildFly, Payara, GlassFish, Liberty, and any CDI-capable runtime.
- **Links:** [GitHub](https://github.com/langchain4j/langchain4j-cdi)

### LangGraph4j
- **Badge:** Framework
- **Description:** Build stateful, multi-agent applications with cyclical graphs. Inspired by Python's LangGraph, works with both LangChain4j and Spring AI. Persistent checkpoints, deep agent architectures, and a Studio web UI.
- **Links:** [Docs](https://langgraph4j.github.io/langgraph4j/) · [GitHub](https://github.com/langgraph4j/langgraph4j)

### Akka Agents
- **Badge:** Framework
- **Description:** Agentic AI platform built on Akka's actor model for distributed, resilient systems. Declarative Effects API for building goal-directed agents with durable memory, multi-agent orchestration, and automatic scaling. Task-based autonomous agents with pause/resume/terminate lifecycle control and task result subscriptions, alongside request-based agents. MCP and A2A protocol support, pluggable LLM providers, runtime prompt updates, and agents auto-exposed as HTTP, gRPC, or MCP endpoints. Java and Scala SDKs.
- **Links:** [Docs](https://doc.akka.io/) · [GitHub](https://github.com/akka/akka-sdk) · [Website](https://akka.io/akka-agents)

### Koog (JetBrains)
- **Badge:** Framework
- **Description:** Agent framework from JetBrains with idiomatic APIs for both Java and Kotlin — fluent builder-style APIs and thread pool executors for Java, a type-safe DSL for Kotlin. Multiplatform (JVM, JS, WasmJS, Android, iOS), A2A protocol support, fault tolerance with persistence, and multi-LLM support.
- **Links:** [Website](https://www.jetbrains.com/koog/) · [GitHub](https://github.com/JetBrains/koog) · [Docs](https://docs.koog.ai/)

### Semantic Kernel (Java)
- **Badge:** Framework
- **Description:** Microsoft's AI orchestration SDK with first-class Java support. Provides prompt chaining, planning, memory, and agent framework abstractions with deep Azure integration.
- **Links:** [GitHub](https://github.com/microsoft/semantic-kernel-java)

### JamJet
- **Badge:** Framework
- **Description:** Action-control layer that sits underneath agent frameworks (LangGraph, CrewAI, OpenAI Agents SDK, Spring AI) to enforce policy: blocking unsafe tool calls, gating risky actions behind human approval, capping costs, and recording audit trails, with crash recovery/replay on a Rust, event-sourced core. On the JVM, a `jamjet-spring-boot-starter` auto-instruments Spring AI's `ChatClient` for durable, audited calls with no code changes, plus a native Java Runtime with virtual threads and no sidecar process.
- **Links:** [Docs](https://docs.jamjet.dev) · [GitHub](https://github.com/jamjet-labs/jamjet) · [Examples](https://github.com/jamjet-labs/jamjet/tree/main/sdk/java/examples)

### Spring AI AgentCore SDK
- **Badge:** SDK
- **Description:** Spring Boot integrations for Amazon Bedrock AgentCore. Auto-configures `/invocations` and `/ping` endpoints, SSE streaming, short- and long-term memory, browser automation via Playwright, and a secure code interpreter. Deploy to AgentCore Runtime (managed, scales to zero) or standalone on EKS/ECS.
- **Links:** [Docs](https://springaicommunity.mintlify.app/projects/incubating/spring-ai-bedrock-agentcore) · [GitHub](https://github.com/spring-ai-community/spring-ai-agentcore)

### MCP Java SDK
- **Badge:** SDK
- **Description:** The official Java SDK for Model Context Protocol servers and clients. Maintained by the Spring AI team. Sync/async, STDIO/Streamable HTTP transports (SSE deprecated as of 2.0), OAuth support via Spring integration. Reached v2.0.0 GA in June 2026 with spec-accurate JSON Schema 2020-12 validation and enforced required fields.
- **Links:** [Docs](https://modelcontextprotocol.io/sdk/java/mcp-overview) · [GitHub](https://github.com/modelcontextprotocol/java-sdk)

### Anthropic Java SDK
- **Badge:** SDK
- **Description:** Official Java SDK for the Claude Messages API. Streaming, retries, structured outputs, extended thinking, code execution, and files API. Build Java apps powered by Claude.
- **Links:** [GitHub](https://github.com/anthropics/anthropic-sdk-java)

### GitHub Copilot SDK for Java
- **Badge:** SDK
- **Description:** Official Java SDK for embedding the GitHub Copilot agentic engine directly into Java applications. Uses the same agentic harness that powers the Copilot CLI — exposes planning, tool calling, file editing, and MCP integration via a simple Java API. Currently in technical preview.
- **Links:** [Docs](https://github.github.com/copilot-sdk-java/) · [GitHub](https://github.com/github/copilot-sdk-java)

### Graal Script Agent
- **Badge:** Library
- **Description:** Early-preview Java library for adding prompt-authored extensions to Java applications. Developers define where an application can be extended; users prompt for the behavior they need. It produces reusable JavaScript or Python extensions that execute locally in a sandbox without another model call.
- **Links:** [Docs](https://graalvm.github.io/graal-script-agent/latest/) · [GitHub](https://github.com/graalvm/graal-script-agent) · [Blog](https://medium.com/graalvm/when-prompts-become-plugins-34a737d30f54)

### Tracy (JetBrains)
- **Badge:** Library
- **Description:** AI tracing library for Kotlin and Java. Captures structured traces from LLM interactions — messages, cost, token usage, and execution time. Implements OpenTelemetry Generative AI Semantic Conventions with exports to Langfuse, Weights & Biases, and more.
- **Links:** [Docs](https://jetbrains.github.io/tracy/latest) · [GitHub](https://github.com/JetBrains/tracy)

### Docling Java
- **Badge:** Library
- **Description:** Official Java client for Docling Serve — invoke document conversion, table detection, formula recognition, reading order analysis, OCR, and more from Java via the Docling Serve backend.
- **Links:** [Docs](https://docling-project.github.io/docling-java/current) · [GitHub](https://github.com/docling-project/docling-java)

### OmniHai
- **Badge:** Library
- **Description:** Unified Java AI utility library for Jakarta EE and MicroProfile. Single API across 10 providers with zero external runtime dependencies — just java.net.http.HttpClient. Chat, streaming, structured outputs, web search, translation, and moderation in a lightweight JAR.
- **Links:** [Website](https://omnihai.org) · [GitHub](https://github.com/omnifaces/omnihai) · [Javadoc](https://javadoc.io/doc/org.omnifaces/omnihai)

### ACP Langchain4j bridge
- **Badge:** Library
- **Description:** An ACP client bridging the official [Kotlin ACP sdk](https://agentclientprotocol.com/libraries/kotlin) to [LangChain4j](https://docs.langchain4j.dev/intro/) and [LangGraph4j](https://github.com/langgraph4j/langgraph4j).
- **Links:** [GitHub](https://github.com/OsgiliathEnterprise/acp-langgraph-langchain-bridge)

### A2A Java SDK
- **Badge:** SDK
- **Description:** The official Java SDK for [Agent-2-Agent Protocol (A2A)](https://a2a-protocol.org) servers and clients. Reference implementation based on Quarkus. Reached 1.0 GA in June 2026 with full JSON-RPC/gRPC/REST transport support, OpenTelemetry integration, and a cross-SDK interop test kit; later releases add programmatic auth wiring, multitenancy and security hardening (CR/LF header-injection prevention, SSRF protection for push-notification URLs, fail-closed task-authorization enforcement), and 1.6.0 (Dec 2026) validates client transport endpoints, binds credentials to trusted recipients and fixes SSE streaming on Quarkus 4.
- **Links:** [GitHub](https://github.com/a2aproject/a2a-java)

### A2A Java SDK for Jakarta Servers
- **Badge:** SDK
- **Description:** Integration of the [A2A Java SDK](https://github.com/a2aproject/a2a-java) for use in Jakarta EE servers (WildFly, Tomcat, Jetty, OpenLiberty, and others).
- **Links:** [GitHub](https://github.com/wildfly-extras/a2a-java-sdk-server-jakarta)

### WildFly AI Feature Pack
- **Badge:** Framework
- **Description:** A feature pack for WildFly, providing seamless LangChain4j-CDI integration and exposing Jakarta EE code as MCP tools via MCP_JAVA Annotations.
- **Links:** [GitHub](https://github.com/wildfly-extras/wildfly-ai-feature-pack)

### MCP_JAVA Annotations
- **Badge:** Library
- **Description:** A framework-agnostic Java library providing core annotations and APIs for implementing Model Context Protocol (MCP) servers and clients. Used by WildFly AI Feature Pack and LangChain4j-CDI. Compatible with OpenLiberty, Quarkus, and other Java frameworks.
- **Links:** [GitHub](https://github.com/mcp-java/java-mcp-annotations)

### Atmosphere
- **Badge:** Framework
- **Description:** A portable layer across Java AI runtimes. Write `@Agent` once against a unified API (tool calling, memory, streaming, structured output); swap the runtime — Spring AI, LangChain4j, Google ADK, Embabel, Koog, or built-in OpenAI — by changing one dependency. `@Coordinator` orchestrates multi-agent fleets with parallel, sequential, and conditional routing. Served over transports (WebTransport/HTTP3, WebSocket, SSE, long-polling, gRPC) and protocols (MCP, A2A, AG-UI). Built by Async-IO.
- **Links:** [Docs](https://atmosphere.github.io/docs/) · [GitHub](https://github.com/Atmosphere/atmosphere) · [Async-IO](https://async-io.live)

### Spring AI Agent Utils
- **Badge:** Library
- **Description:** Community library from the Spring AI team that brings Claude Code-inspired agentic primitives to Spring AI applications — file operations, shell execution, web fetch, task/subagent orchestration, auto-memory, and a portable Agent Skills implementation. Built on Spring AI 2.0's agentic foundation.
- **Links:** [Docs](https://springaicommunity.mintlify.app/projects/incubating/spring-ai-agent-utils) · [GitHub](https://github.com/spring-ai-community/spring-ai-agent-utils)

### Spring AI A2A
- **Badge:** SDK
- **Description:** Spring Boot integration for building Agent2Agent (A2A) protocol servers. Auto-configured JSON-RPC endpoints and task lifecycle handling wired to Spring AI's `ChatClient`, with full `@Tool` support and multi-agent orchestration. Complements the A2A Java SDK for Spring applications.
- **Links:** [GitHub](https://github.com/spring-ai-community/spring-ai-a2a)

### Spring AI Session
- **Badge:** Library
- **Description:** Event-sourced conversation memory for Spring AI. Structured events with identity, timestamps, and session ownership; turn-aware compaction that trims history on turn boundaries; multi-agent branch isolation; keyword search over history; and pluggable in-memory or JDBC repositories via an SPI.
- **Links:** [Docs](https://spring-ai-community.github.io/spring-ai-session/) · [GitHub](https://github.com/spring-ai-community/spring-ai-session)

### Spring AI Playground
- **Badge:** Framework
- **Description:** Cross-platform desktop app from the Spring AI Community that acts as a local execution layer for AI agent tools. Build, test, and publish MCP tools with a deny-first sandbox, per-tool risk levels, and human-in-the-loop approval for sensitive operations, plus observability dashboards for tokens, cost, traces, and tool execution.
- **Links:** [GitHub](https://github.com/spring-ai-community/spring-ai-playground)

### Spring AI TypeSafe
- **Badge:** Library
- **Description:** Spring AI Community integration for TypeSafe AI's hosted Jev API. It answers typed yes/no, choice, and score questions for classification, scoring, and routing without generating text, and provides Spring AI integrations for judging and self-refinement, guardrails, RAG filtering and reranking, tool selection, and evaluation. Version 0.1.0 is available on Maven Central.
- **Links:** [Docs](https://spring-ai-community.github.io/spring-ai-typesafe/latest/) · [GitHub](https://github.com/spring-ai-community/spring-ai-typesafe) · [Article](https://spring.io/blog/2026/09/21/spring-ai-typesafe-structured-judgment)

### Jakarta Agentic AI
- **Badge:** Framework
- **Description:** Eclipse Foundation specification proposal defining vendor-neutral APIs for building, deploying, and running AI agents on Jakarta EE runtimes. Annotation-based programming model (`@Agent`, `@Trigger`, `@Decision`, `@Action`, `@Outcome`) built on CDI, REST, and Config — pluggable with existing frameworks like LangChain4j and Spring AI rather than replacing them. Proposed by Payara and Reza Rahman, backed by Oracle, Fujitsu, and OmniFish; version 1.0 under active development.
- **Links:** [GitHub](https://github.com/jakartaee/agentic-ai) · [Spec](https://jakarta.ee/specifications/agentic-ai/1.0/) · [Announcement](https://payara.fish/blog/announcing-the-jakarta-agentic-ai-project/)

### AgentScope Java
- **Badge:** Framework
- **Description:** Alibaba's JVM-native framework for production-ready, distributed agents. Event-streaming architecture, permission-gated tool execution, sandboxed tool execution (local, Docker, or Kubernetes), and distributed session/memory backed by Redis, MySQL, or PostgreSQL. Reached v2.0.0 GA in July 2026.
- **Links:** [Website](https://java.agentscope.io/) · [GitHub](https://github.com/agentscope-ai/agentscope-java)

### JVector
- **Badge:** Library
- **Description:** DataStax's pure-Java embedded vector search engine combining DiskANN and HNSW graph designs for approximate nearest-neighbor search, SIMD-accelerated via the Java Vector API. Supports indexes larger than available memory via two-pass compressed search. Powers Apache Cassandra and AstraDB; has an official LangChain4j embedding-store integration.
- **Links:** [GitHub](https://github.com/datastax/jvector) · [LangChain4j Integration](https://docs.langchain4j.dev/integrations/embedding-stores/jvector/)

### Milvus Java SDK
- **Badge:** Library
- **Description:** Official Java client for Milvus, one of the most widely used open-source vector databases. Type-safe API for collection management, ANN and hybrid search, and bulk import, with modular packaging (core plus an optional BulkWriter module). Commonly paired with LangChain4j and Spring AI vector-store integrations in Java RAG stacks.
- **Links:** [GitHub](https://github.com/milvus-io/milvus-sdk-java) · [Website](https://milvus.io)

### ClawRunr
- **Badge:** Framework
- **Description:** Open-source personal AI agent runtime built on Spring Boot, Spring AI, and JobRunr — runs entirely on your own hardware. Schedules and executes background tasks, browses the web, and manages work via human-readable Markdown files, with multi-channel support (chat UI, Telegram, Discord) and pluggable OpenAI, Anthropic, or Ollama providers. Built by the JobRunr team; started as a demo and grew into a community project.
- **Links:** [GitHub](https://github.com/ClawRunr/JavaClaw) · [Website](https://clawrunr.io/)

### MCP Toolbox Java SDK
- **Badge:** SDK
- **Description:** Official Google Java client library for MCP Toolbox. Lets Java agents (Spring Boot, Quarkus, Jakarta EE) discover and invoke Toolbox-defined tools — database queries, API calls — via a type-safe, async-first `CompletableFuture` API with Google Cloud ADC authentication. Apache 2.0; feature set is still catching up to the Python, JS, and Go SDKs.
- **Links:** [Docs](https://mcp-toolbox.dev/documentation/introduction/) · [GitHub](https://github.com/googleapis/mcp-toolbox-sdk-java)

### Tools4AI
- **Badge:** Framework
- **Description:** Pure-Java agentic framework that converts natural-language prompts into executable actions — Java method calls, REST endpoints, shell commands, or Swagger API calls — with multi-provider support across Gemini, OpenAI, Anthropic, and LocalAI. No Spring dependency required. MIT licensed, published to Maven Central.
- **Links:** [GitHub](https://github.com/vishalmysore/Tools4AI) · [Javadoc](https://javadoc.io/doc/io.github.vishalmysore/tools4ai/latest/index.html)

### EclipseStore
- **Badge:** Library
- **Description:** Eclipse Foundation's Java-native persistence engine — stores and loads full object graphs with microsecond response times, no JPA/ORM overhead. Version 4 integrates JVector into its GigaMap indexing, turning EclipseStore into an embedded, pure-Java vector database: HNSW similarity search, on-disk indexing for datasets larger than memory, and Product Quantization to shrink embedding footprints by up to 90%.
- **Links:** [GitHub](https://github.com/eclipse-store/store) · [Docs](https://docs.eclipsestore.io/manual/gigamap/index.html) · [Blog](https://microstream.one/blog/2026/02/13/eclipsestore-4-beta-build-vector-database-apps-with-pure-java/)

### OpenAI Java SDK
- **Badge:** SDK
- **Description:** Official Java client library for the OpenAI API, maintained by OpenAI. Written in Kotlin with full Java interop. Typed access to Chat Completions and the Responses API, streaming, structured outputs, function calling, and asynchronous execution via `CompletableFuture`.
- **Links:** [GitHub](https://github.com/openai/openai-java)

### Google Gen AI Java SDK
- **Badge:** SDK
- **Description:** Google's official Java SDK unifying access to the Gemini Developer API and Vertex AI. Supports Gemini text/chat, Imagen image generation, Veo video generation, embeddings, token counting, and automatic function calling, with streaming and async options. Distinct from [Google ADK for Java](#google-adk-for-java), which is an agent-orchestration framework built on top of it.
- **Links:** [GitHub](https://github.com/googleapis/java-genai) · [Docs](https://googleapis.github.io/java-genai/javadoc/)

### Google Gen AI SDK for Kotlin
- **Badge:** SDK
- **Description:** Google's official Kotlin Multiplatform SDK (JVM, Android) for the Gemini Developer API and Gemini Enterprise Agent Platform. Coroutines-based streaming via `Flow`, multi-turn chat, multimodal input, automatic function calling, Google Search grounding, and the WebSocket-based Live API. Published to Maven Central.
- **Links:** [GitHub](https://github.com/googleapis/kotlin-genai)

### IBM watsonx.ai Java SDK
- **Badge:** SDK
- **Description:** IBM's official Java SDK for the watsonx.ai enterprise AI platform. Chat completions, streaming, tool calling, embeddings, text classification/extraction/detection, reranking, and time-series forecasting, for both IBM Cloud and on-premises (CP4D) deployments. Integrates with LangChain4j, Quarkus, and Apache Camel.
- **Links:** [GitHub](https://github.com/IBM/watsonx-ai-java-sdk) · [Docs](https://ibm.github.io/watsonx-ai-java-sdk/)

### Spring AI — watsonx.ai
- **Badge:** SDK
- **Description:** Official Spring AI integration for IBM watsonx.ai. Spring Boot auto-configuration for chat (IBM Granite, Meta Llama, Mistral AI), embeddings, content moderation (HAP, PII, Granite Guardian), and document reranking via Spring AI's portable abstractions. Supports streaming, function calling, and reactive programming with WebFlux.
- **Links:** [Docs](https://spring-ai-community.github.io/spring-ai-watsonx-ai) · [GitHub](https://github.com/spring-ai-community/spring-ai-watsonx-ai)

### SAP AI SDK for Java
- **Badge:** SDK
- **Description:** SAP's official Java SDK for integrating generative AI into enterprise applications via SAP AI Core and the Generative AI Hub. Orchestration service integration, prompt templating, grounding, data masking, content filtering, and Spring AI compatibility.
- **Links:** [GitHub](https://github.com/SAP/ai-sdk-java)

### Tiberius
- **Badge:** Library
- **Description:** Java security and safety testing framework for Java LLM-enriched applications, integrating with JUnit 5 and Spring Boot so adversarial testing lives in the standard test suite. 200+ attack probes across the OWASP LLM Top 10, probabilistic testing (via PUnit) for non-deterministic LLM outputs, fixture-based regression testing, bias testing, model fingerprinting, and LangChain4j guardrail validation. Apache 2.0.
- **Links:** [Docs](https://github.com/tiberius-security/tiberius/blob/main/docs/langchain4j-guardrail-testing.md) · [GitHub](https://github.com/tiberius-security/tiberius) · [Blog](https://foojay.io/today/tiberius-a-security-testing-framework-for-llm-applications-in-java/) · [Article](https://dev.karakun.com/2026/07/20/llm-security-testing-java-tiberius.html) · [Podcast](https://foojay.io/today/foojay-podcast-99/)

### Dokimos
- **Badge:** Library
- **Description:** LLM and agent evaluation framework for Java and Kotlin that runs in JUnit and CI. Provides dataset-driven experiments, built-in correctness, faithfulness, hallucination, tool-call, cost, and latency evaluators, plus integrations for Spring AI, Spring AI Alibaba, LangChain4j, Koog, and Embabel. MIT licensed and published to Maven Central.
- **Links:** [Website](https://dokimos.dev/) · [GitHub](https://github.com/dokimos-dev/dokimos) · [Javadoc](https://dokimos.dev/apidocs/)

### Rage4J
- **Badge:** Library
- **Description:** Java 21+ evaluation library for testing RAG pipelines and AI agents with familiar JUnit assertions. Measures answer correctness, faithfulness, relevance, semantic similarity, BLEU/ROUGE, and tool-call accuracy, with JSONL persistence and HTML reports for CI. MIT licensed and published to Maven Central.
- **Links:** [Docs](https://rage4j.dev/docs/intro) · [GitHub](https://github.com/explore-de/rage4j) · [Website](https://rage4j.dev/)

### Ollama4j
- **Badge:** SDK
- **Description:** Java client library for running models via a local Ollama server. Chat, streaming, tool/function calling (including MCP tools), vision-model image inputs, embeddings, and model management, with Prometheus metrics support. Requires Java 17+, published to Maven Central.
- **Links:** [GitHub](https://github.com/ollama4j/ollama4j)

### Cohere Java SDK
- **Badge:** SDK
- **Description:** Official Java SDK for the Cohere API, generated and maintained by Cohere. Chat, embeddings, reranking, and classification endpoints, published to Maven Central.
- **Links:** [GitHub](https://github.com/cohere-ai/cohere-java)

### kyo-ai
- **Badge:** Framework
- **Description:** AI module for Kyo, the Scala 3 algebraic-effects toolkit. Makes an LLM call a typed, composable value — schema derived from your result type, tool-call loop, and conversation threading handled automatically, streaming and persistent actor-backed agents included. Multi-provider (OpenAI-compatible, Anthropic). As of Kyo 1.0.0-RC5 (July 2026), `kyo-ai` moved into the main Kyo monorepo alongside a new `kyo-mcp` module for MCP server/client support. Apache 2.0.
- **Links:** [GitHub](https://github.com/getkyo/kyo/tree/main/kyo-ai) · [Website](https://getkyo.io/)

### zio-bedrock-converse
- **Badge:** SDK
- **Description:** Typed Scala 3 access to the Amazon Bedrock Converse API, built on ZIO and ZIO HTTP. Three abstraction levels — low-level wire control, single-turn requests, and multi-turn agentic loops with automatic tool dispatching — with tool schemas derived from Scala types and streaming text responses. Typed end-to-end with no `DynamicValue` in the public API. Apache 2.0.
- **Links:** [GitHub](https://github.com/jamesward/zio-bedrock-converse)

### zio-http-mcp
- **Badge:** Library
- **Description:** MCP server and client library for Scala 3, ZIO, and ZIO HTTP. Typed tool inputs and outputs via ZIO Schema, resources and prompt templates, OAuth 2.1 authorization, stateful or stateless HTTP transports, and server-initiated messaging (sampling, elicitation) over SSE. Supports the 2025-11-25 and 2026-07-28 MCP protocol revisions with automatic negotiation.
- **Links:** [GitHub](https://github.com/jamesward/zio-http-mcp)

### Tachyon
- **Badge:** Framework
- **Description:** Java 21+ runtime for building high-performance MCP servers — write blocking handler code and virtual threads run it off the Netty event loop, no reactive boilerplate. Stateless by default with optional sessions, native Netty transports (io_uring/epoll/kqueue), a Kotlin DSL, and full MCP 2025-11-25 and 2026-07-28 support verified against the official conformance tests. Apache 2.0, currently in beta.
- **Links:** [GitHub](https://github.com/kpavlov/tachyon)

### Solon-AI
- **Badge:** Framework
- **Description:** Full-scenario Java AI application module of the Solon framework ecosystem — LLM chat and tool/skill calling, RAG knowledge bases, MCP client/server support, and ReAct/multi-agent Team orchestration. Embeddable in Spring Boot, jFinal, Vert.x, and Quarkus; supports Java 8–25.
- **Links:** [GitHub](https://github.com/opensolon/solon-ai)

### AWS SDK for Java v2 — Bedrock
- **Badge:** SDK
- **Description:** Official AWS SDK for Java v2 modules (`bedrockruntime`, `bedrockagentruntime`) for invoking Amazon Bedrock foundation models and Bedrock Agents from Java. Part of the actively-released `aws-sdk-java-v2` monorepo, joining the Google Gen AI, IBM watsonx.ai, and SAP AI Java SDKs already listed here.
- **Links:** [GitHub](https://github.com/aws/aws-sdk-java-v2) · [Maven Central](https://central.sonatype.com/artifact/software.amazon.awssdk/bedrockruntime)

### Qdrant Java Client
- **Badge:** Library
- **Description:** Official Java client for the Qdrant vector database — collection management, vector upsert, and similarity search over gRPC, with sync and async (`ListenableFuture`) support.
- **Links:** [GitHub](https://github.com/qdrant/java-client)

### Weaviate Java Client
- **Badge:** Library
- **Description:** Official Java client for the Weaviate vector database. The v6 line is a from-scratch rewrite for Weaviate ≥1.32, replacing the deprecated v5 client, with a "Tucked Builder" API for data ingestion, semantic search, filtering, and collection management.
- **Links:** [GitHub](https://github.com/weaviate/java-client) · [Docs](https://docs.weaviate.io/weaviate/client-libraries/java)

### Pinecone Java Client
- **Badge:** Library
- **Description:** Official Java client for the Pinecone vector database. Covers index management (serverless, pod-based, BYOC, sparse indexes), collection operations, vector upsert/query/fetch/update/delete, namespace management, and Pinecone's hosted inference API (embeddings, reranking, model listing). Joins the site's other official vector-database clients for Qdrant, Weaviate, and Milvus.
- **Links:** [GitHub](https://github.com/pinecone-io/pinecone-java-client)

### Testcontainers Ollama Module
- **Badge:** Library
- **Description:** Official Testcontainers-for-Java module for spinning up disposable Ollama containers in integration tests — pull models and commit custom images for reuse. Commonly paired with Spring AI, LangChain4j, and Quarkus LangChain4j to test local-LLM code paths.
- **Links:** [Docs](https://java.testcontainers.org/modules/ollama/) · [GitHub](https://github.com/testcontainers/testcontainers-java/tree/main/modules/ollama)

### Camel LangChain4j Components
- **Badge:** Framework
- **Description:** Official Apache Camel components that let Camel routes call any LangChain4j-supported LLM. The chat component (since Camel 4.5) covers single, prompted, and multi-turn LLM calls with RAG enrichment; the agent component (since Camel 4.14) adds stateful/stateless AI agents that can invoke Camel routes as tools plus MCP client integration. Producer-only endpoints (`langchain4j-chat:id`, `langchain4j-agent:id`) fit naturally into existing integration pipelines. Camel 4.22 generalized tool exposure beyond LangChain4j: `camel-ai-tool` defines a route-as-tool once for use with LangChain4j, Spring AI, or OpenAI, and `camel-mcp-server` exposes tagged routes directly as MCP tools.
- **Links:** [Chat Component Docs](https://camel.apache.org/components/next/langchain4j-chat-component.html) · [Agent Component Docs](https://camel.apache.org/components/next/langchain4j-agent-component.html) · [GitHub](https://github.com/apache/camel)

### Google ADK for Kotlin
- **Badge:** Framework
- **Description:** Google's official Kotlin port of the Agent Development Kit, reaching 1.0 GA in September 2026 with full feature parity with ADK Core. Built on Kotlin Multiplatform with hierarchical multi-agent orchestration and human-in-the-loop workflows; Android-focused extensions add on-device inference via LiteRT-LM and ML Kit, Firebase AI Logic for hybrid cloud workflows, and state persistence through Room and AppSearch.
- **Links:** [Docs](https://adk.dev/) · [GitHub](https://github.com/google/adk-kotlin) · [Announcement](https://developers.googleblog.com/announcing-adk-for-kotlin-10-building-production-ready-ai-agents-in-kotlin-android-and-beyond/)

### LLM4S
- **Badge:** Framework
- **Description:** Scala 3 framework for building LLM applications — multi-provider support (OpenAI, Anthropic, Azure OpenAI, Gemini, DeepSeek, Cohere, Mistral, OpenRouter, Ollama), an agent framework with tool calling via ScalaMeta, RAG/vector stores, multimodal input, and OpenTelemetry/Langfuse tracing. Broader in scope than the site's other Scala entries (kyo-ai, zio-bedrock-converse) — closer to a "LangChain4j for Scala." Pre-1.0, MIT licensed, active development with weekly community dev-hours.
- **Links:** [Website](https://llm4s.org/) · [GitHub](https://github.com/llm4s/llm4s)

### Agents-Flex
- **Badge:** Framework
- **Description:** Lightweight Java AI application framework positioned as a Spring AI counterpart — unified abstractions for LLM calls, tool calling, agents (ReAct, routing, sub-agents), RAG with vector stores, MCP, a Skills system, and Text2SQL. Runs on plain Java, Spring Boot, or other JVM stacks (Java 8+). Apache 2.0, with frequent releases.
- **Links:** [GitHub](https://github.com/agents-flex/agents-flex)

### Spring AI Alibaba
- **Badge:** Framework
- **Description:** Alibaba Cloud's production-ready framework for agentic, workflow, and multi-agent Java applications, built on top of Spring AI. Graph-based orchestration (`SequentialAgent`, `ParallelAgent`, `RoutingAgent`, `LoopAgent`), multimodal ReactAgent support, MCP integration, and a built-in Admin observability/eval console. JDK 17+, Apache 2.0.
- **Links:** [GitHub](https://github.com/alibaba/spring-ai-alibaba)

### BoxLang AI
- **Badge:** Framework
- **Description:** Unified AI platform for the JVM from Ortus Solutions (makers of BoxLang and ColdBox). One API across 15+ providers, plus multi-agent orchestration with parent-child hierarchies, an Agent Skills system implementing Anthropic's open standard, MCP support (consuming and serving), 20+ memory types with vector RAG, and a composable middleware pipeline. Reached v3.0 in 2026; v3.4.0 (Sep 2026) added gateway session management, live run control, batch tool-call approvals, and prompt-injection/PII guard middleware. Apache 2.0.
- **Links:** [Website](https://ai.boxlang.io/) · [Docs](https://ai.ortusbooks.com) · [GitHub](https://github.com/ortus-boxlang/bx-ai)

### Quarkus Flow
- **Badge:** Framework
- **Description:** Lightweight, low-dependency workflow engine for Quarkus built on the CNCF Open Workflow Specification. Injects LangChain4j `@RegisterAiService` beans directly into workflows as steps, enabling multi-step agentic pipelines with branching, retries, and human-in-the-loop events — no manual orchestration required. Fluent Java DSL, CDI-first, native-image support. Reached 1.0.0 in August 2026. Apache 2.0.
- **Links:** [Docs](https://docs.quarkiverse.io/quarkus-flow/dev/index.html) · [GitHub](https://github.com/quarkiverse/quarkus-flow)

### Agent Client
- **Badge:** Framework
- **Description:** Portable Java API for autonomous CLI coding agents — Claude Code, Gemini CLI, Codex, Grok, and more — behind one `AgentClient` interface, with an optional Spring Boot auto-configuration layer and sandboxed execution. Full provider-parity testing for five providers; four more (Amazon Q, Amp, Qwen Code, SWE-agent) are experimental. Created by Spring AI project lead Mark Pollack as the successor to the now-archived `spring-ai-community/agent-client`; current releases use the Business Source License 1.1 (pre-0.18 versions remain Apache 2.0).
- **Links:** [Docs](https://lab.pollack.ai/projects/agent-client) · [GitHub](https://github.com/markpollack/agent-client)

### Erupt
- **Badge:** Framework
- **Description:** Annotation-driven Java admin framework (Spring Boot 3, Java 17+) that generates a full CRUD admin UI from a single annotated JPA entity. Its `erupt-ai` module adds an AI harness with 50+ LLM providers, MCP-native tool calling, and A2A multi-agent communication, with tools secured through the same role-based access control as the generated admin pages. Apache 2.0.
- **Links:** [Docs](https://docs.erupt.xyz) · [GitHub](https://github.com/erupts/erupt) · [Demo](https://demo.erupt.xyz)

### DVARA LLM Gateway
- **Badge:** Framework
- **Description:** Open-source, OpenAI-compatible LLM gateway for Java 25+ from the DVARA AI governance platform, with Spring Boot starters. Routes to 14 providers and adds policy enforcement, PII redaction, guardrails, rate limits, spend control, and a tamper-evident audit log; the wider platform also covers MCP and A2A traffic. Apache 2.0.
- **Links:** [Website](https://dvarahq.com/) · [GitHub](https://github.com/dvarahq/dvara)

### Claude Agent SDK for Java
- **Badge:** SDK
- **Description:** Java SDK for driving the Claude Code CLI as a subprocess, with three APIs — one-shot `Query`, blocking multi-turn `ClaudeSyncClient`, and reactive `ClaudeAsyncClient` (Project Reactor). Supports hooks, permission callbacks, MCP server integration, and subagent definitions, with no native dependencies. Created by Spring AI project lead Mark Pollack, continuing development from the archived `spring-ai-community/claude-agent-sdk-java`. Complements [Agent Client](#agent-client), which targets multiple CLI coding agents instead of just Claude Code. Apache 2.0.
- **Links:** [Docs](https://lab.pollack.ai/projects/claude-agent-sdk) · [GitHub](https://github.com/markpollack/claude-agent-sdk-java)

### Vectors (Integrallis)
- **Badge:** Library
- **Description:** Embedded vector search and persistence library for Java — indexed similarity search, durable local state, and metadata filtering in-process without a separate vector-database service. Built on the JDK Vector API for SIMD distance kernels, with FLAT/HNSW/Vamana/IVF index types, eight quantization methods, and Spring AI and LangChain4j adapters. Requires JDK 25+. Core modules Apache 2.0; distributed-tier modules use FSL-1.1-ALv2, converting to Apache 2.0 on a documented change date. From Integrallis, makers of [ModelJARs](#modeljars).
- **Links:** [GitHub](https://github.com/integrallis/vectors)

### LiteFlow
- **Badge:** Framework
- **Description:** Lightweight, DSL-driven component orchestration engine for Java that treats AI agents as first-class components alongside ordinary business-logic nodes (since v2.16.0). Supports sync/async and dynamic orchestration, multi-language scripting, nested rules, and hot deployment without restarts. Apache 2.0, part of the Dromara ecosystem.
- **Links:** [GitHub](https://github.com/dromara/liteflow)

### EDDI
- **Badge:** Framework
- **Description:** Config-driven, multi-agent orchestration middleware for conversational AI built on Quarkus/Java — JSON-defined agents, 12+ LLM providers, MCP/A2A protocol support, RAG, persistent memory, and enterprise compliance controls (EU AI Act, GDPR, HIPAA) without custom code. Ships as a Red Hat–certified Docker image. Apache 2.0, from Labs AI.
- **Links:** [Website](https://eddi.technology) · [GitHub](https://github.com/labsai/EDDI)

---

## Java with Code Assistants

Technologies that supercharge Java development when paired with AI code assistants — from MCP servers that give agents live Javadoc access, to reusable skill packages and IDE integrations.

**Section focus:** Prioritize tools that bridge the gap between AI assistants and the Java ecosystem — MCP servers, skill registries, IDE plugins, and context providers — over general-purpose AI tools.

### AI-Git-Bot
- **Badge:** Assistant
- **Description:** Self-hosted AI workflow automation platform for Git repositories. Automates pull request reviews, test generation, issue management, and documentation synchronization with the support of multiple AI backends. Pure Java application with a Spring-Boot based architecture.
- **Links:** [Website](https://gitbot.eu/) · [GitHub](https://github.com/tmseidel/ai-git-bot)

### Javadocs.dev MCP Server
- **Badge:** MCP Server
- **Description:** Gives AI assistants live access to Java, Kotlin, and Scala library documentation from Maven Central. Six tools including latest-version lookup, Javadoc symbol browsing, and source file retrieval. Connect any MCP client via Streamable HTTP.
- **Links:** website: https://www.javadocs.dev/

### JetBrains AI
- **Badge:** Assistant
- **Description:** AI-powered coding assistance built into IntelliJ IDEA and all JetBrains IDEs. Context-aware code completion, next-edit suggestions, and an agent-mode chat for refactoring, test generation, and complex tasks. Deep understanding of Java, Kotlin, and Scala project conventions. Supports cloud LLMs (Gemini, OpenAI, Anthropic) plus bring-your-own-key.
- **Links:** [Website](https://www.jetbrains.com/ai/) · [Docs](https://www.jetbrains.com/help/idea/ai-assistant.html)

### SkillsJars
- **Badge:** Skills
- **Description:** A packaging format and registry for distributing reusable AI agent skills as Maven/Gradle JARs. Skills are Markdown files (`SKILL.md`) under `META-INF/skills/` that teach AI agents domain-specific patterns. Discover and load skills on demand in Claude Code, Kiro, and Spring AI apps.
- **Links:** website: https://www.skillsjars.com/

### jvm-skills
- **Badge:** Skills
- **Description:** Curated directory of AI coding skills from JVM ecosystem engineers. Opinionated best-practice guides that AI tools (Claude Code, Cursor, Copilot) use as context — covering Spring Boot, jOOQ, Testcontainers, Docker, and more. Only lists skills that teach AI something it wouldn't know on its own.
- **Links:** [Website](https://jvmskills.com) · [GitHub](https://github.com/jvm-skills/jvm-skills)

### Awesome GitHub Copilot
- **Badge:** Skills
- **Description:** Awesome Copilot Skills is a curated registry of reusable AI agent skills that developers can plug into agents, providing ready-made capabilities, prompts, and workflows. It helps Java AI developers quickly extend agent functionality without building everything from scratch.
- **Links:** website: https://awesome-copilot.github.com/skills/?q=java

### jOOQ MCP Server
- **Badge:** MCP Server
- **Description:** Gives AI assistants live access to jOOQ documentation and examples. Connect any MCP client via Streamable HTTP.
- **Links:** website: https://jooq-mcp.martinelli.ch/

### Vaadin MCP Server
- **Badge:** MCP Server
- **Description:** Gives AI assistants live access to Vaadin documentation and examples. Connect any MCP client via Streamable HTTP.
- **Links:** website: https://mcp.vaadin.com/docs/

### Quarkus Agent MCP
- **Badge:** MCP Server
- **Description:** Official standalone MCP server from the Quarkus team that teaches AI coding agents to work with Quarkus applications — scaffolding new projects, controlling the app lifecycle, proxying Dev MCP tools, and searching Quarkus documentation. Runs as a separate process that survives app crashes, so agents can read logs and fix code after failures. Works with Claude Code, GitHub Copilot, Cursor, and JetBrains AI.
- **Links:** [Blog](https://quarkus.io/blog/introducing-agent-mcp/) · [GitHub](https://github.com/quarkusio/quarkus-agent-mcp)

### Open Liberty MCP Server
- **Badge:** MCP Server
- **Description:** Built-in Open Liberty runtime feature (`mcpServer-1.0`) that exposes Jakarta EE and CDI business logic as MCP tools for agentic AI workflows — role-based authorization, dynamic tool registration, and streamable transport. Actively developed through 2026 beta releases from IBM's Open Liberty team.
- **Links:** [Blog](https://openliberty.io/blog/2025/10/23/mcp-standalone-blog.html) · [Website](https://openliberty.io/)

### Maven Tools MCP
- **Badge:** MCP Server
- **Description:** Gives AI agents dependency intelligence from Maven Central — version lookup, upgrade comparisons, CVE and license health signals, and POM-aware resolution across Maven, Gradle, SBT, and Mill projects. Helps agents make safer automated dependency-upgrade decisions.
- **Links:** [GitHub](https://github.com/arvindand/maven-tools-mcp)

### Nanolog
- **Badge:** Library
- **Description:** Java 8+ logging library with an agent mode for tests and applications run by coding agents. It collapses repeated log entries, prints a run summary, and saves the full Nanolog log to disk. A Maven demo runs the same failing test with agent mode off and on.
- **Links:** [GitHub](https://github.com/nanolaba/nanolog) · [Maven demo](https://github.com/nanolaba/nanolog#try-agent-mode-on-a-failing-test)

### JVM Pulse
- **Badge:** Extension
- **Description:** GitHub Copilot canvas extension that profiles a Java project's garbage collection and JFR telemetry — detects the build tool and JDK, runs a representative workload, and analyzes it with Microsoft's GCToolkit and the JDK `jfr` CLI. Surfaces throughput, pause times, heap usage, and allocation hot spots in an interactive dashboard, with an "Analyze with AI" hand-off into Copilot for tuning recommendations. Created by Bruno Borges. MIT license.
- **Links:** [GitHub](https://github.com/brunoborges/jvm-pulse) · [Blog](https://foojay.io/today/i-asked-github-copilot-to-profile-a-java-app-it-found-a-bug-in-my-heap-sizing-and-offered-to-fix-it/)

### IntelliJ IDEA MCP Server
- **Badge:** MCP Server
- **Description:** IntelliJ IDEA's built-in Model Context Protocol server, bundled and enabled by default since version 2025.2. Exposes over 100 IDE tools — code analysis, refactoring, debugging, run configurations, database operations — to external MCP clients like Claude Code, Claude Desktop, Cursor, and VS Code. Distinct from the JetBrains AI Assistant plugin above.
- **Links:** [Docs](https://www.jetbrains.com/help/idea/mcp-server.html)

### Apache Camel MCP Server
- **Badge:** MCP Server
- **Description:** Official MCP server shipped with Apache Camel 4.18 (`camel-jbang-mcp`). Exposes the live Camel and Kamelet catalogs, endpoint-URI validation, route understanding, and security analysis as 16 tools for AI coding assistants. Built on Quarkus, runs via JBang, supports STDIO and HTTP/SSE transports.
- **Links:** [Blog](https://camel.apache.org/blog/2026/02/camel-jbang-mcp/) · [Manual](https://camel.apache.org/manual/camel-jbang-mcp.html)

### Micronaut Fun MCP Server
- **Badge:** MCP Server
- **Description:** Official MCP server from the Micronaut project team giving AI assistants search access to Micronaut documentation and Guides via OpenSearch. Confirmed integrations for Claude Code, Claude Desktop, VS Code, cline, and IntelliJ IDEA.
- **Links:** [Website](https://micronaut.fun/) · [GitHub](https://github.com/micronaut-projects/micronaut-fun)

### Develocity MCP Servers
- **Badge:** MCP Server
- **Description:** Two official MCP servers from Gradle Inc.'s Develocity platform — one for per-build data (exceptions, stack traces, test outcomes, cache performance) to investigate failures, and an Analytics server for org-wide queries like flaky-test trends and cache effectiveness. Covers Gradle, Maven, sbt, and Bazel builds.
- **Links:** [Docs](https://docs.develocity.ai/2026.1/integrations/mcp-servers/)

### AssistAI (Eclipse IDE MCP Server)
- **Badge:** Extension
- **Description:** Community Eclipse IDE plugin (formerly "eclipse-chatgpt-plugin") that exposes the Eclipse workspace as an MCP server — code analysis, refactoring, build/debug control, and Git operations via EGit — so external AI agents like Claude Code edit through Eclipse's JDT APIs instead of the raw filesystem, keeping incremental compilation and error highlighting in sync. Also bundles an inline AI chat view. MIT licensed.
- **Links:** [Eclipse Marketplace](https://marketplace.eclipse.org/content/assistai-eclipse-ide-mcp-server-ai-agents) · [GitHub](https://github.com/gradusnikov/eclipse-chatgpt-plugin)

### SonarQube MCP Server
- **Badge:** MCP Server
- **Description:** Official MCP server from SonarSource exposing SonarQube Cloud/Server code-quality and security analysis to AI coding agents — issue management, security hotspots, quality gates, coverage, and dependency risk across 50+ tools. Distributed as a Docker image.
- **Links:** [GitHub](https://github.com/SonarSource/sonarqube-mcp-server)

### TDA (Thread Dump Analyzer)
- **Badge:** MCP Server
- **Description:** JVM diagnostics tool for analyzing thread dumps and heap data — deadlocks, bottlenecks, virtual-thread pinning — across JDK 1.4–21+. Usable as a standalone Swing GUI, a JConsole/VisualVM plugin, or a headless MCP server for AI tools like Claude and Cursor.
- **Links:** [GitHub](https://github.com/irockel/tda)

### JAFAR
- **Badge:** MCP Server
- **Description:** Fast, modern Java Flight Recorder (JFR) parser for the JVM with typed and untyped parsing APIs, heap-dump analysis, and an interactive analysis shell. Its `jfr-mcp` module exposes JFR analysis as MCP tools, letting AI agents like Claude directly investigate JVM performance recordings. Apache 2.0, early-stage but active.
- **Links:** [GitHub](https://github.com/btraceio/jafar) · [Blog](https://jbachorik.github.io/posts/jfr-mcp-serve)

### MCP JDWP Java
- **Badge:** MCP Server
- **Description:** MCP server giving AI agents full debugger control over running Java applications via JDWP/JDI — inspect locals, fields, threads, and object graphs; set conditional, deferred, and chained breakpoints; evaluate expressions in suspended frames; and trace execution with non-intrusive logpoints and field watchpoints, all without restarting the JVM. Runs entirely locally over STDIO. Built on Spring Boot and Spring AI MCP. MIT licensed.
- **Links:** [GitHub](https://github.com/fgforrest/mcp-jdwp-java)

### SolonCode
- **Badge:** Assistant
- **Description:** Open-source, provider-agnostic AI coding agent built on the Solon-AI framework, targeting Java 8–26 runtimes. CLI, web, and desktop-IDE interfaces with auto-edit, approval-based execution, and planning agent modes — an open alternative to Claude Code.
- **Links:** [GitHub](https://github.com/opensolon/soloncode)

### Junie
- **Badge:** Assistant
- **Description:** JetBrains' autonomous coding agent — plans and executes multi-step edits, runs tests and the debugger, and opens PRs. Reached GA in June 2026 with a standalone bring-your-own-key CLI (Anthropic, OpenAI, Google, xAI, OpenRouter, Copilot) alongside its JetBrains IDE integration. Distinct from the general-purpose JetBrains AI Assistant above.
- **Links:** [Docs](https://www.jetbrains.com/help/ai-assistant/junie-agent.html) · [Marketplace](https://plugins.jetbrains.com/plugin/26104-junie-the-ai-coding-agent-by-jetbrains)

### SkillHub
- **Badge:** Skills
- **Description:** Self-hosted, open-source registry for publishing and versioning AI agent skill packages behind an enterprise firewall — RBAC governance, audit logging, and Docker/Kubernetes deployment. Spring Boot 3 (Java 21) backend with a React/TypeScript UI. From iFlytek, Apache 2.0.
- **Links:** [GitHub](https://github.com/iflytek/skillhub)

---

## Inference & Training

Run models, train classifiers, and do ML inference directly on the JVM — no Python required.
### Deliverance
- **Badge:** Inference
- **Description:** Deliverance is a Java inference engine capable of generating text, tokenizing input, computing embeddings, and more. Can be used as embedded library inside your Java application or as an HTTP server /chat/completion). Deliverance also provides chat and Rag Chat through vibrant-maven-plugin allowing you to chat with your code!
- **Links:** [GitHub](https://github.com/edwardcapriolo/deliverance) [Dockerhub](https://hub.docker.com/r/ecapriolo/deliverance)

### Lighter
- **Badge:** Library
- **Description:** Java-first tensor engine for highly efficient numerical operations in LLM inference. Provides Panama, native SIMD, GPU, and Naive execution providers, with Safetensors support and data types including F32, BF16, F16, I8, and Q4.
- **Links:** [Website](https://openj.ai/lighter.html) · [GitHub](https://github.com/edwardcapriolo/reckoning) · [Maven Central](https://central.sonatype.com/artifact/io.teknek.reckoning/tensor) · [Technical notes](https://github.com/edwardcapriolo/reckoning/blob/main/core/lighter_tensor2.md)

### Sketches
- **Badge:** Library
- **Description:** Java library for constrained LLM generation using regular-expression patterns, fixed choices, or typed Java records. Applies constraints while the model generates tokens and deserializes structured results, as part of the Reckoning runtime.
- **Links:** [Website](https://openj.ai/sketches.html) · [Docs](https://github.com/edwardcapriolo/reckoning/blob/main/core/guided_generation.md)

### Jlama
- **Badge:** Inference
- **Description:** ⚠️ No longer actively maintained. Modern LLM inference engine written in pure Java. Runs Llama, Gemma, Mistral, and more locally on CPU. Uses Java's Vector API (Project Panama) for SIMD-accelerated matrix math. Supports SafeTensors format, quantized models, and distributed inference.
- **Links:** [GitHub](https://github.com/tjake/Jlama) · [Tutorial](https://www.baeldung.com/java-jlama-llm)

### Deep Java Library (DJL)
- **Badge:** Inference
- **Description:** AWS's high-level, engine-agnostic deep learning framework. Supports PyTorch, TensorFlow, ONNX Runtime, and XGBoost backends. DJLServing provides high-performance model serving.
- **Links:** [GitHub](https://github.com/deepjavalibrary/djl) · [InfoQ](https://www.infoq.com/articles/java-machine-learning-djl/)

### ONNX Runtime Java
- **Badge:** Inference
- **Description:** Run transformer and classical ML models directly on the JVM. Hardware acceleration via CUDA, DirectML, CoreML, and more. Enables deploying scikit-learn, PyTorch, and HuggingFace models as ONNX in Java without Python at inference time.
- **Links:** [Docs](https://onnxruntime.ai/docs/get-started/with-java.html) · [InfoQ Guide](https://www.infoq.com/articles/onnx-ai-inference-with-java/)

### inference4j
- **Badge:** Inference
- **Description:** Inference-only library wrapping ONNX Runtime behind typed Java APIs for image classification, object detection, CLIP, speech-to-text, embeddings, reranking, NER, and text generation — taking standard Java types rather than tensors. Downloads and caches models from Hugging Face automatically, and ships a Spring Boot starter. Also publishes the only Maven Central build of Microsoft's onnxruntime-genai Java bindings.
- **Links:** [GitHub](https://github.com/inference4j/inference4j) · [Docs](https://inference4j.github.io/inference4j)

### Tribuo
- **Badge:** Training
- **Description:** Oracle Labs' ML library for classification, regression, clustering, and anomaly detection. Strong typing, provenance tracking for reproducibility, and integrations with XGBoost, ONNX Runtime, TensorFlow, and LibSVM.
- **Links:** [Website](https://tribuo.org/) · [GitHub](https://github.com/oracle/tribuo)

### Smile
- **Badge:** Training
- **Description:** Comprehensive machine-learning engine for Java, Scala, and Kotlin, covering classification, regression, clustering, feature engineering, model validation, NLP, and numerical computing. Also provides LibTorch-backed GPU deep learning and Llama/Qwen inference with an OpenAI-compatible server. Actively maintained and published to Maven Central.
- **Links:** [Website](https://www.aihalo.dev/) · [GitHub](https://github.com/haifengl/smile) · [Java API](https://www.aihalo.dev/api/java/index.html)

### jitLLM
- **Badge:** Inference
- **Description:** JVM-native LLM inference and serving engine from the University of Manchester's Beehive Lab (TornadoVM team), formerly JLLM and GPULlama3.java. TornadoVM JIT-compiles its Java transformer kernels for NVIDIA, Intel, AMD, and Apple GPUs via CUDA, OpenCL, or Metal. Supports Llama 3, Mistral, Qwen, Phi-3, Granite, Gemma, and DeepSeek-R1-Distill models in GGUF format, an OpenAI-compatible server, and official LangChain4j and Quarkus integrations; published to Maven Central for Java 21 and 25.
- **Links:** [GitHub](https://github.com/beehive-lab/jitllm) · [Website](https://www.tornadovm.org/jitllm) · [Maven Central](https://central.sonatype.com/artifact/io.github.beehive-lab/jitllm)

### Quixotic AI
- **Badge:** Inference
- **Description:** Modular, pure-Java AI stack from Quixotic AI (Switzerland). Its jinfer engine provides chat, vision, embeddings, and text-to-speech inference with Spring AI and LangChain4j integrations and GraalVM Native Image support. Companion libraries cover GGUF and Safetensors reading/writing, tokenizers, and quantized matrix multiplication. Apache 2.0.
- **Links:** [Website](https://qxotic.ai/) · [GitHub](https://github.com/qxoticai/qxotic)

### JUno
- **Badge:** Inference
- **Description:** Java Unified Neural Orchestration: pure-Java distributed LLM inference and LoRA fine-tuning for GGUF models, run standalone, as a cluster, or embedded as a JVM library. Splits models across nodes with pipeline or tensor parallelism over gRPC, uses CUDA or ROCm GPUs through the Panama FFI with a CPU fallback, and serves an OpenAI-compatible REST API. Requires JDK 25+; Apache 2.0, published to Maven Central as `cab.ml:juno-bom`.
- **Links:** [Website](https://ml.cab/juno.html) · [GitHub](https://github.com/ml-cab/juno)

### TornadoVM
- **Badge:** Inference
- **Description:** GPU programming framework for Java — JIT-compiles Java bytecode into CUDA, OpenCL, Apple Metal and AMD HIP at runtime, running on GPUs and multi-core CPUs. Powers jitLLM's GPU acceleration. Supports AMD GPUs through a HIP backend and Eclipse OpenJ9/IBM Semeru; v8.3.1 adds cuSolverDx, cuBLASDx and cuFFTDx calls inside `TileContext` kernels (CUDA 13.5) and opt-in Java array bounds checks in kernels. From the University of Manchester's Beehive Lab.
- **Links:** [Website](https://www.tornadovm.org) · [GitHub](https://github.com/beehive-lab/TornadoVM) · [Docs](https://tornadovm.readthedocs.io/en/latest/)

### ModelJARs
- **Badge:** Inference
- **Description:** Community registry that publishes AI models as versioned marker JARs, so a model becomes an ordinary Maven or Gradle dependency (`org.modeljars.huggingface:…`) pinned by SHA-256 to an immutable Hugging Face revision instead of vendored weights. Covers GGUF, Safetensors, and CACT artifacts, and ships a native CLI for search/pull plus the Java 25 Models runtime for in-process inference, with pure-Java Vector API, native, TornadoVM GPU, and Apple Foundation Models backends. Maintainers qualify each artifact in CI and publish benchmarks against llama.cpp and Ollama. From Integrallis.
- **Links:** [Website](https://modeljars.org/) · [GitHub](https://github.com/ModelJars/modeljars) · [Docs](https://integrallis.github.io/models/docs/models/current/index.html) · [Benchmarks](https://modeljars.org/benchmarks/)

### TensorFlow Java
- **Badge:** Training
- **Description:** Java bindings for TensorFlow, maintained by the TensorFlow JVM SIG. Train and deploy TF models entirely in Java. Available as an optional Tribuo integration. Suitable for teams that want to stay within the JVM ecosystem while using TensorFlow's model formats.
- **Links:** [Docs](https://www.tensorflow.org/jvm) · [GitHub](https://github.com/tensorflow/java)

### Eclipse Deeplearning4j (DL4J)
- **Badge:** Training
- **Description:** Long-standing JVM deep-learning suite — DL4J for model building, ND4J for linear algebra, SameDiff for automatic differentiation, and DataVec for ETL. GPU/CPU acceleration and distributed training via Spark, plus model import from Keras, TensorFlow, and ONNX/PyTorch. Maintained by Konduit under the Eclipse Foundation.
- **Links:** [Website](https://deeplearning4j.konduit.ai/) · [GitHub](https://github.com/deeplearning4j/deeplearning4j)

### Apache OpenNLP
- **Badge:** Training
- **Description:** Apache's Java-native NLP toolkit — tokenization, part-of-speech tagging, named entity recognition, chunking, parsing, and language detection, with pluggable MaxEnt, Perceptron, Naive Bayes, and SVM classifiers. Actively maintained, with a Java 21-targeted 3.0 branch in progress.
- **Links:** [Website](https://opennlp.apache.org) · [GitHub](https://github.com/apache/opennlp)

---

## People to Follow

Key voices at the intersection of Java and AI.
Notes:
- Alphabetical by last name
- Indicate if someone is a Java Champion using a badge on its own line (below the name, above the role). Don't repeat "Java Champion" in the role text. Lookup: https://github.com/aalmiray/java-champions/blob/main/java-champions.yml
- Add profile photos if found.
- Add Twitter, GitHub, LinkedIn, Bluesky, YouTube, if available.

### Sandra Ahlgrimm

- **Badge:** Person
- **Initials:** SA
- **Photo:** https://avatars.githubusercontent.com/u/5214683?v=4
- **Role:** Senior Cloud Advocate for Java — Microsoft/GitHub; focused on GitHub Copilot for Java developers and LangChain4j integrations, co-leads a local JUG, and represents Microsoft on the GraalVM Program Advisory Board
- **Links:** [GitHub](https://github.com/sandraahlgrimm) · [LinkedIn](https://www.linkedin.com/in/sandraahlgrimm/)

### Jean-François Arcand

- **Badge:** Person
- **Java Champion**
- **Initials:** JA
- **Photo:** https://avatars.githubusercontent.com/u/51285?v=4
- **Role:** Creator of the original Atmosphere Framework, Grizzly, and AsyncHttpClient; now building the new Atmosphere real-time transport layer for Java AI agents
- **Links:** [@jfarcand](https://twitter.com/jfarcand) · [GitHub](https://github.com/jfarcand) · [LinkedIn](https://www.linkedin.com/in/jfarcand/)

### Jaroslav Bachorik

- **Badge:** Person
- **Initials:** JB
- **Photo:** https://avatars.githubusercontent.com/u/738413?v=4
- **Role:** JVM serviceability engineer — Datadog; creator of BTrace and JAFAR, a modern JFR parser whose `jfr-mcp` module lets AI agents analyze JVM Flight Recorder data directly
- **Links:** [@BachorikJ](https://twitter.com/BachorikJ) · [GitHub](https://github.com/jbachorik) · [Blog](https://jbachorik.github.io)

### Zineb Bendhiba

- **Badge:** Person
- **Initials:** ZB
- **Photo:** https://avatars.githubusercontent.com/u/12056979?v=4
- **Role:** Principal Software Engineer — IBM; Apache Camel PMC member, maintains Camel Quarkus and Quarkus Qdrant, lead author of Camel 4.22's `camel-ai-tool` and `camel-mcp-server`
- **Links:** [@ZinebBendhiba](https://x.com/ZinebBendhiba) · [Bluesky](https://bsky.app/profile/zinebbendhiba.com) · [GitHub](https://github.com/zbendhiba) · [LinkedIn](https://www.linkedin.com/in/zbendhiba/) · [Website](https://zinebbendhiba.com/)

### Bruno Borges

- **Badge:** Person
- **Java Champion**
- **Initials:** BB
- **Photo:** https://avatars.githubusercontent.com/u/129743?v=4
- **Role:** Principal Program Manager — Microsoft Java Engineering Group
- **Links:** [@brunoborges](https://twitter.com/brunoborges) · [Bluesky](https://bsky.app/profile/brunoborges.bsky.social) · [GitHub](https://github.com/brunoborges) · [LinkedIn](https://ca.linkedin.com/in/brunocborges) · [Blog](https://blog.brunoborges.info/)

### Vadim Briliantov

- **Badge:** Person
- **Initials:** VB
- **Photo:** https://avatars.githubusercontent.com/u/24360128?v=4
- **Role:** Technical Lead of Koog / AI Agents Platform — JetBrains
- **Links:** [GitHub](https://github.com/Ololoshechkin) · [LinkedIn](https://hu.linkedin.com/in/vadim-briliantov) · [Blog](https://medium.com/@vadim.briliantov)

### Holly Cummins

- **Badge:** Person
- **Java Champion**
- **Initials:** HC
- **Photo:** https://avatars.githubusercontent.com/u/11509290?v=4
- **Role:** Senior Principal Software Engineer — IBM Quarkus team
- **Links:** [@holly_cummins](https://twitter.com/holly_cummins) · [Bluesky](https://bsky.app/profile/hollycummins.com) · [GitHub](https://github.com/holly-cummins) · [LinkedIn](https://linkedin.com/in/holly-k-cummins/) · [Website](https://hollycummins.com)

### Eric Deandrea

- **Badge:** Person
- **Java Champion**
- **Initials:** ED
- **Photo:** https://avatars.githubusercontent.com/u/363447?v=4
- **Role:** [Docling Java](https://docling-project.github.io/docling-java/current) project lead, contributor to LangChain4j, Sr. Principal Software Engineer at IBM
- **Links:** [Bluesky](https://bsky.app/profile/ericdeandrea.dev) · [@edeandrea](https://x.com/edeandrea) · [GitHub](https://github.com/edeandrea) · [LinkedIn](https://www.linkedin.com/in/edeandrea/)

### Ronald Dehuysser

- **Badge:** Person
- **Initials:** RD
- **Photo:** https://avatars.githubusercontent.com/u/567842?v=4
- **Role:** Creator of JobRunr and ClawRunr
- **Links:** [@rdehuyss](https://twitter.com/rdehuyss) · [GitHub](https://github.com/rdehuyss) · [LinkedIn](https://www.linkedin.com/in/ronalddehuysser)

### Sébastien Deleuze

- **Badge:** Person
- **Initials:** SD
- **Photo:** https://avatars.githubusercontent.com/u/141109?v=4
- **Role:** Spring Framework core committer, Spring AI/MCP integration — Broadcom
- **Links:** [@sdeleuze](https://x.com/sdeleuze) · [Bluesky](https://bsky.app/profile/seb.deleuze.fr) · [GitHub](https://github.com/sdeleuze) · [LinkedIn](https://www.linkedin.com/in/deleuze) · [Blog](https://seb.deleuze.fr)

### Iryna Dohndorf

- **Badge:** Person
- **Dr.-Ing.**
- **Initials:** ID
- **Photo:** https://avatars.githubusercontent.com/u/79046580?v=4
- **Role:** Creator of Tiberius - Java security and safety testing framework for LLM applications; software engineer at Karakun; her work sits at the intersection of Java engineering, AI safety, and antifragile system design
- **Links:** [GitHub](https://github.com/IDohndorf) · [LinkedIn](https://www.linkedin.com/in/iryna-dohndorf/) · [Website](https://iryna-dohndorf.netlify.app/)

### Julien Dubois

- **Badge:** Person
- **Java Champion**
- **Initials:** JD
- **Photo:** https://avatars.githubusercontent.com/u/316835?v=4
- **Role:** Creator of JHipster; leads a Developer Relations team at Microsoft focused on agentic developer tools for Java/Spring Boot
- **Links:** [@juliendubois](https://twitter.com/juliendubois) · [Bluesky](https://bsky.app/profile/jdubois.bsky.social) · [GitHub](https://github.com/jdubois) · [LinkedIn](https://www.linkedin.com/in/juliendubois/) · [Website](https://www.julien-dubois.com/)

### Markus Eisele

- **Badge:** Person
- **Java Champion**
- **Initials:** ME
- **Photo:** https://avatars.githubusercontent.com/u/1358554?v=4
- **Role:** Developer Advocate — IBM Research, JavaLand founder
- **Links:** [@myfear](https://twitter.com/myfear) · [Bluesky](https://bsky.app/profile/myfear.com) · [GitHub](https://github.com/myfear) · [LinkedIn](https://www.linkedin.com/in/markuseisele/) · [Blog](https://blog.eisele.net/)

### Clement Escoffier

- **Badge:** Person
- **Java Champion**
- **Initials:** CE
- **Photo:** https://avatars.githubusercontent.com/u/402301?v=4
- **Role:** Red Hat Distinguished Engineer, Quarkus co-creator, works on the Quarkus LangChain4j extension
- **Links:** [GitHub](https://github.com/cescoffier) · [foojay](https://foojay.io/today/author/clement-escoffier/)

### Mario Fusco

- **Badge:** Person
- **Java Champion**
- **Initials:** MF
- **Photo:** https://avatars.githubusercontent.com/u/372781?v=4
- **Role:** LangChain4j core team, Sr. Principal Software Engineer at IBM
- **Links:** [@mariofusco](https://x.com/mariofusco) · [GitHub](https://github.com/mariofusco) · [LinkedIn](https://www.linkedin.com/in/mario-fusco-3467213/)

### Antonio Goncalves

- **Badge:** Person
- **Java Champion**
- **Initials:** AG
- **Photo:** https://avatars.githubusercontent.com/u/729277?v=4
- **Role:** Principal Software Engineer at Microsoft CoreAI, ParisJUG, Devoxx France, Café IA, book author
- **Links:** [@agoncal](https://twitter.com/agoncal) · [Bluesky](https://bsky.app/profile/agoncal.bsky.social) · [GitHub](https://github.com/agoncal) · [LinkedIn](https://www.linkedin.com/in/agoncal/) · [Blog](https://antoniogoncalves.org)

### Ilayaperumal Gopinathan

- **Badge:** Person
- **Initials:** IG
- **Photo:** https://avatars.githubusercontent.com/u/151690?v=4
- **Role:** Spring AI team, Broadcom; regularly drives Spring AI release announcements
- **Links:** [GitHub](https://github.com/ilayaperumalg) · [Spring.io](https://spring.io/authors/ilayaperumalg/)

### Frank Greco

- **Badge:** Person
- **Java Champion**
- **Initials:** FG
- **Photo:** https://avatars.githubusercontent.com/u/193434?v=4
- **Role:** NYJavaSIG founder, AI 4 Java educator, JSR 381 co-author
- **Links:** [@frankgreco](https://twitter.com/frankgreco) · [Bluesky](https://bsky.app/profile/frankgreco.bsky.social) · [GitHub](https://github.com/fgreco55) · [LinkedIn](https://www.linkedin.com/in/frankdgreco/) · [Website](https://ai4java.com)

### Ivar Grimstad

- **Badge:** Person
- **Java Champion**
- **Initials:** IG
- **Photo:** https://avatars.githubusercontent.com/u/149188?v=4
- **Role:** Jakarta EE Developer Advocate — Eclipse Foundation; speaks on bringing AI to Jakarta EE (Jakarta Agentic AI)
- **Links:** [@ivar_grimstad](https://twitter.com/ivar_grimstad) · [Bluesky](https://bsky.app/profile/theguywiththeduketattoo.com) · [GitHub](https://github.com/ivargrimstad) · [LinkedIn](https://www.linkedin.com/in/ivargrimstad/) · [Website](https://www.agilejava.eu)

### Emmanuel Hugonnet

- **Badge:** Person
- **Initials:** EH
- **Photo:** https://avatars.githubusercontent.com/u/73053?v=4
- **Role:** Software Engineer — IBM; WildFly core contributor driving most of the recent AI work across WildFly AI Feature Pack and LangChain4j-CDI
- **Links:** [@ehsavoie](https://twitter.com/ehsavoie) · [Bluesky](https://bsky.app/profile/ehsavoie.bsky.social) · [GitHub](https://github.com/ehsavoie) · [LinkedIn](https://www.linkedin.com/in/ehsavoie/) · [Website](https://www.ehsavoie.com)

### Rod Johnson

- **Badge:** Person
- **Java Champion**
- **Initials:** RJ
- **Photo:** https://avatars.githubusercontent.com/u/1916583?v=4
- **Role:** Creator of Spring Framework, CEO of Embabel
- **Links:** [@springrod](https://twitter.com/springrod) · [GitHub](https://github.com/johnsonr) · [LinkedIn](https://www.linkedin.com/in/johnsonroda/) · [Blog](https://medium.com/@springrod)

### Daniel Kec

- **Badge:** Person
- **Initials:** DK
- **Photo:** https://avatars.githubusercontent.com/u/1773630?v=4
- **Role:** Helidon developer — Oracle
- **Links:** [@danielkec](https://twitter.com/danielkec) · [Bluesky](https://bsky.app/profile/kec.bsky.social) · [GitHub](https://github.com/danielkec) · [LinkedIn](https://www.linkedin.com/in/danielkec/)

### Kenneth Kousen

- **Badge:** Person
- **Java Champion**
- **Initials:** KK
- **Photo:** https://avatars.githubusercontent.com/u/22784?v=4
- **Role:** Author of six books including *Kotlin Cookbook* and *Modern Java Recipes*. O'Reilly instructor for AI + Java courses. Professor of Practice in Computer Science at Trinity College. President of Kousen IT, Inc.
- **Links:** [@kenkousen](https://twitter.com/kenkousen) · [Bluesky](https://bsky.app/profile/kousenit.com) · [GitHub](https://github.com/kousen) · [LinkedIn](https://www.linkedin.com/in/kenkousen/) · [Website](https://www.kousenit.com/) · [Newsletter](https://kenkousen.substack.com) · [YouTube](https://youtube.com/@talesfromthejarside)

### Guillaume Laforge

- **Badge:** Person
- **Java Champion**
- **Initials:** GL
- **Photo:** https://avatars.githubusercontent.com/u/47907?v=4
- **Role:** Google Developer Advocate — Java, Groovy, AI
- **Links:** [@glaforge](https://twitter.com/glaforge) · [Bluesky](https://bsky.app/profile/glaforge.bsky.social) · [GitHub](https://github.com/glaforge) · [LinkedIn](https://www.linkedin.com/in/glaforge/) · [Blog](https://glaforge.dev/)

### Dmytro Liubarskyi

- **Badge:** Person
- **Initials:** DL
- **Photo:** https://avatars.githubusercontent.com/u/3154404?v=4
- **Role:** Creator of LangChain4j, Principal Architect — IBM
- **Links:** [Bluesky](https://bsky.app/profile/dmythro.bsky.social) · [GitHub](https://github.com/dliubarskyi) · [LinkedIn](https://www.linkedin.com/in/dmytro-liubarskyi/)

### Josh Long

- **Badge:** Person
- **Java Champion**
- **Initials:** JL
- **Photo:** https://avatars.githubusercontent.com/u/54473?v=4
- **Role:** Spring Developer Advocate at Broadcom
- **Links:** [@starbuxman](https://twitter.com/starbuxman) · [Bluesky](https://bsky.app/profile/starbuxman.joshlong.com) · [GitHub](https://github.com/joshlong) · [LinkedIn](https://www.linkedin.com/in/joshlong/) · [Spring Blog](https://spring.io/authors/joshlong/)

### T. Jake Luciani

- **Badge:** Person
- **Initials:** TK
- **Photo:** https://avatars.githubusercontent.com/u/44456?v=4
- **Role:** Creator of Jlama — Java LLM inference
- **Links:** [@tjake](https://twitter.com/tjake) · [GitHub](https://github.com/tjake) · [LinkedIn](https://www.linkedin.com/in/tjake/)

### Loïc Magnette

- **Badge:** Person
- **Initials:** LM
- **Photo:** https://avatars.githubusercontent.com/u/6390187?v=4
- **Role:** Senior Software Engineer — Oniryx; BeJUG (Belgian Java User Group) co-organizer, writes and speaks on LangChain4j agentic workflows for Quarkus
- **Links:** [@LoMagnette](https://x.com/LoMagnette) · [Bluesky](https://bsky.app/profile/lomagnette.bsky.social) · [GitHub](https://github.com/lomagnette) · [LinkedIn](https://www.linkedin.com/in/lomagnette/) · [Blog](https://lomagnette.github.io/)

### François Martin

- **Badge:** Person
- **Initials:** FM
- **Photo:** https://avatars.githubusercontent.com/u/14319020?v=4
- **Role:** International speaker and author, Oracle ACE Associate, senior full-stack software engineer
- **Links:** [@fmartin_](https://x.com/fmartin_) · [GitHub](https://github.com/martinfrancois) · [LinkedIn](https://www.linkedin.com/in/fran%c3%a7oismartin/) · [Bluesky](https://bsky.app/profile/fmartin.ch) · [YouTube](https://www.youtube.com/@fmartindev) · [Website](https://fmartin.ch)

### Simon Martinelli

- **Badge:** Person
- **Java Champion**
- **Initials:** SM
- **Photo:** https://avatars.githubusercontent.com/u/593352?v=4
- **Role:** Independent consultant, teacher, author, and speaker. Creator of the AI Unified Process and jOOQ MCP Server
- **Links:** [@simas_ch](https://twitter.com/simas_ch) · [GitHub](https://github.com/simasch) · [LinkedIn](https://www.linkedin.com/in/simonmartinelli/) · [Website](https://martinelli.ch)

### Ana-Maria Mihalceanu

- **Badge:** Person
- **Java Champion**
- **Initials:** AM
- **Photo:** https://avatars.githubusercontent.com/u/9703337?v=4
- **Role:** Senior Developer Advocate, Java Platform Group at Oracle; writes and speaks on Java MCP tooling and AI, co-founder of the Bucharest Software Craftsmanship Community
- **Links:** [@ammbra1508](https://twitter.com/ammbra1508) · [GitHub](https://github.com/ammbra) · [LinkedIn](https://www.linkedin.com/in/ana-maria-mihalceanu-1508/)

### Vishal Mysore

- **Badge:** Person
- **Initials:** VM
- **Photo:** https://avatars.githubusercontent.com/u/25938717?v=4
- **Role:** Creator of Tools4AI
- **Links:** [GitHub](https://github.com/vishalmysore) · [LinkedIn](https://www.linkedin.com/in/vishalrow/) · [Blog](https://medium.com/@visrow)

### Daniel Oh

- **Badge:** Person
- **Java Champion**
- **Initials:** DO
- **Photo:** https://avatars.githubusercontent.com/u/14066977?v=4
- **Role:** Senior Principal Developer Advocate — Red Hat; CNCF Ambassador speaking on agentic AI and cloud-native Java
- **Links:** [@danieloh30](https://twitter.com/danieloh30) · [Bluesky](https://bsky.app/profile/danieloh30.bsky.social) · [LinkedIn](https://www.linkedin.com/in/daniel-oh-083818112/)

### Michalis Papadimitriou

- **Badge:** Person
- **Initials:** MP
- **Photo:** https://avatars.githubusercontent.com/u/8652854?v=4
- **Role:** Research Fellow, University of Manchester and Senior Software Engineer at Neo4j; TornadoVM core maintainer and lead author of jitLLM (formerly GPULlama3.java), GPU-accelerated LLM inference in pure Java
- **Links:** [GitHub](https://github.com/mikepapadim) · [LinkedIn](https://www.linkedin.com/in/michalis-papadimitriou/) · [Website](https://mpapadimitriou.com/)

### Konstantin Pavlov

- **Badge:** Person
- **Initials:** KP
- **Photo:** https://avatars.githubusercontent.com/u/1517853?v=4
- **Role:** Creator of Tachyon; maintainer of mokksy.dev and LangChain4j Kotlin extensions
- **Links:** [Bluesky](https://bsky.app/profile/kpavlov.me) · [GitHub](https://github.com/kpavlov) · [Blog](https://kpavlov.me)

### Susanne Pieterse

- **Badge:** Person
- **Initials:** SP
- **Photo:** https://avatars.githubusercontent.com/u/18641509?v=4
- **Role:** Senior Software Engineer & iSAQB-certified Software Architect — OPEN.nl; LangChain4j contributor teaching Java teams to build reliable AI agents
- **Links:** [Bluesky](https://bsky.app/profile/susivic.bsky.social) · [GitHub](https://github.com/Sus4nne)

### Mark Pollack

- **Badge:** Person
- **Initials:** MP
- **Photo:** https://avatars.githubusercontent.com/u/247466?v=4
- **Role:** Spring AI project lead
- **Links:** [@markpollack](https://twitter.com/markpollack) · [GitHub](https://github.com/markpollack) · [LinkedIn](https://www.linkedin.com/in/marklpollack/)

### Lize Raes

- **Badge:** Person
- **Initials:** LR
- **Photo:** https://avatars.githubusercontent.com/u/49833622?v=4
- **Role:** LangChain4j core team, Developer Advocate at Oracle
- **Links:** [@LizeRaes](https://twitter.com/LizeRaes) · [GitHub](https://github.com/LizeRaes) · [LinkedIn](https://www.linkedin.com/in/lize-raes-a8a34110/)

### Reza Rahman

- **Badge:** Person
- **Java Champion**
- **Initials:** RR
- **Photo:** https://avatars.githubusercontent.com/u/3622346?v=4
- **Role:** Jakarta Agentic AI project lead at Payara/Azul, Jakarta EE Ambassadors founder
- **Links:** [GitHub](https://github.com/m-reza-rahman) · [LinkedIn](https://www.linkedin.com/in/javareza) · [Website](https://reza-rahman.me)

### K. Siva Prasad Reddy

- **Badge:** Person
- **Initials:** SR
- **Photo:** https://avatars.githubusercontent.com/u/542428?v=4
- **Role:** Developer Advocate at JetBrains, author of *Beginning Spring Boot 3*
- **Links:** [@sivalabs](https://twitter.com/sivalabs) · [GitHub](https://github.com/sivaprasadreddy) · [LinkedIn](https://in.linkedin.com/in/ksivaprasadreddy) · [YouTube](https://youtube.com/sivalabs) · [Blog](https://sivalabs.in)

### Jennifer Reif

- **Badge:** Person
- **Java Champion**
- **Initials:** JR
- **Photo:** https://avatars.githubusercontent.com/u/14850786?v=4
- **Role:** Developer Advocate at Neo4j
- **Links:** [@JMHReif](https://twitter.com/JMHReif) · [GitHub](https://github.com/JMHReif) · [LinkedIn](https://www.linkedin.com/in/jmhreif/) · [Website](https://jmhreif.com)

### Victor Rentea

- **Badge:** Person
- **Java Champion**
- **Initials:** VR
- **Photo:** https://avatars.githubusercontent.com/u/12481094?v=4
- **Role:** Independent trainer and consultant; runs a full-day "Agentic Engineering" workshop covering MCP, context/prompt engineering, and multi-agent orchestration for Java teams, and speaks on AI-augmented engineering at Java conferences
- **Links:** [@victorrentea](https://x.com/victorrentea) · [GitHub](https://github.com/victorrentea) · [LinkedIn](https://ro.linkedin.com/in/victor-rentea-trainer) · [Website](https://victorrentea.ro/)

### Baruch Sadogursky

- **Badge:** Person
- **Java Champion**
- **Initials:** BS
- **Photo:** https://avatars.githubusercontent.com/u/247332?v=4
- **Role:** Developer Advocate at Tessl, co-author of *Liquid Software* and *DevOps Tools for Java Developers*
- **Links:** [@jbaruch](https://twitter.com/jbaruch) · [Bluesky](https://bsky.app/profile/jbaru.ch) · [GitHub](https://github.com/jbaruch) · [LinkedIn](https://www.linkedin.com/in/jbaruch/) · [Website](https://speaking.jbaru.ch)

### Timo Salm

- **Badge:** Person
- **Initials:** TS
- **Photo:** https://avatars.githubusercontent.com/u/52704922?v=4
- **Role:** Principal Solutions Engineer, VMware Tanzu at Broadcom; frequent conference speaker comparing Java agentic-AI frameworks (Spring AI, LangChain4j, Embabel)
- **Links:** [@salmto](https://twitter.com/salmto) · [GitHub](https://github.com/timosalm) · [LinkedIn](https://www.linkedin.com/in/timosalm)

### Otavio Santana

- **Badge:** Person
- **Java Champion**
- **Initials:** OS
- **Photo:** https://avatars.githubusercontent.com/u/863011?v=4
- **Role:** Jakarta Data/Jakarta NoSQL spec lead, Eclipse JNoSQL creator, writes on building AI agents with Jakarta EE and LangChain4j
- **Links:** [@otaviojava](https://twitter.com/otaviojava) · [GitHub](https://github.com/otaviojava) · [LinkedIn](https://www.linkedin.com/in/otaviojava/) · [Website](https://otaviojava.com/) · [YouTube](https://www.youtube.com/@otaviojava)

### Oleg Šelajev

- **Badge:** Person
- **Java Champion**
- **Initials:** OŠ
- **Photo:** https://avatars.githubusercontent.com/u/426039?v=4
- **Role:** Developer Relations Lead for AI — Docker
- **Links:** [@shelajev](https://twitter.com/shelajev) · [GitHub](https://github.com/shelajev) · [LinkedIn](https://www.linkedin.com/in/shelajev/)

### Zoran Sevarac

- **Badge:** Person
- **Java Champion**
- **Initials:** ZS
- **Photo:** https://avatars.githubusercontent.com/u/158153?v=4
- **Role:** Associate Professor, University of Belgrade; creator of Deep Netts and Neuroph, pure-Java deep learning libraries, and JSR-381 (Visual Recognition API) co-lead
- **Links:** [GitHub](https://github.com/sevarac) · [LinkedIn](https://www.linkedin.com/in/zoran-sevarac-phd-49a9a411/) · [Website](https://www.zoransevarac.com/)

### Bartosz Sorrentino

- **Badge:** Person
- **Initials:** BS
- **Photo:** https://avatars.githubusercontent.com/u/301596?v=4
- **Role:** LangGraph4j creator, Principal Software Architect
- **Links:** [@bsorrentinoJ](https://twitter.com/bsorrentinoJ) · [GitHub](https://github.com/bsorrentino) · [LinkedIn](https://www.linkedin.com/in/bartolomeosorrentino/)

### Alex Soto Bueno

- **Badge:** Person
- **Java Champion**
- **Initials:** AS
- **Photo:** https://avatars.githubusercontent.com/u/1517153?v=4
- **Role:** Director of Developer Experience — Red Hat, co-author of "AI Agents with Java" (O'Reilly)
- **Links:** [@alexsotob](https://twitter.com/alexsotob) · [GitHub](https://github.com/lordofthejars) · [Blog](https://www.lordofthejars.com)

### Venkat Subramaniam

- **Badge:** Person
- **Java Champion**
- **Initials:** VS
- **Photo:** https://avatars.githubusercontent.com/u/5804?v=4
- **Role:** Founder of Agile Developer, creator of the dev2next and Arc of AI conferences, award-winning author, and instructor at the University of Houston
- **Links:** [@venkat_s](https://twitter.com/venkat_s) · [Bluesky](https://bsky.app/profile/venkats.bsky.social) · [GitHub](https://github.com/venkats) · [LinkedIn](https://www.linkedin.com/in/vsubramaniam/)

### Christian Tzolov

- **Badge:** Person
- **Initials:** CT
- **Photo:** https://avatars.githubusercontent.com/u/1351573?v=4
- **Role:** Spring AI lead, MCP Java SDK founder, Spring team at Broadcom
- **Links:** [@christzolov](https://twitter.com/christzolov) · [Bluesky](https://bsky.app/profile/tzolov.bsky.social) · [GitHub](https://github.com/tzolov) · [LinkedIn](https://www.linkedin.com/in/tzolov/)

### Dan Vega

- **Badge:** Person
- **Java Champion**
- **Initials:** DV
- **Photo:** https://avatars.githubusercontent.com/u/349507?v=4
- **Role:** Spring Developer Advocate, YouTube educator
- **Links:** [@therealdanvega](https://twitter.com/therealdanvega) · [Bluesky](https://bsky.app/profile/danvega.dev) · [GitHub](https://github.com/danvega) · [LinkedIn](https://www.linkedin.com/in/danvega/) · [Blog](https://www.danvega.dev/)

### Dmitry Vinnik

- **Badge:** Person
- **Initials:** DV
- **Photo:** https://avatars.githubusercontent.com/u/12485205?v=4
- **Role:** Lead Developer Advocate at Meta
- **Links:** [@DmitryVinnik](https://twitter.com/DmitryVinnik) · [GitHub](https://github.com/dmitryvinn) · [LinkedIn](https://www.linkedin.com/in/dmitry-vinnik/) · [Blog](https://dvinnik.dev/)

### Thomas Vitale

- **Badge:** Person
- **Java Champion**
- **Initials:** TV
- **Photo:** https://avatars.githubusercontent.com/u/8523418?v=4
- **Role:** Spring AI Lead Contributor, creator of Arconia, author of *Cloud Native Spring in Action*
- **Links:** [@vitalethomas](https://x.com/vitalethomas) · [Bluesky](https://bsky.app/profile/thomasvitale.com) · [GitHub](https://github.com/ThomasVitale) · [LinkedIn](https://www.linkedin.com/in/vitalethomas/) · [Website](https://www.thomasvitale.com)

### Craig Walls

- **Badge:** Person
- **Java Champion**
- **Initials:** CW
- **Photo:** https://avatars.githubusercontent.com/u/167926?v=4
- **Role:** Author of *Spring AI in Action*
- **Links:** [@habuma](https://twitter.com/habuma) · [Bluesky](https://bsky.app/profile/habuma.com) · [GitHub](https://github.com/habuma) · [LinkedIn](https://www.linkedin.com/in/habuma)

### James Ward

- **Badge:** Person
- **Java Champion**
- **Initials:** JW
- **Photo:** https://avatars.githubusercontent.com/u/65043?v=4
- **Role:** Developer Advocate — Java, Kotlin, Cloud, AI
- **Links:** [@_JamesWard](https://twitter.com/_jamesward) · [Bluesky](https://bsky.app/profile/jamesward.com) · [GitHub](https://github.com/jamesward) · [LinkedIn](https://www.linkedin.com/in/jamesward) · [Blog](https://jamesward.com)

### Pascal Wilbrink

- **Badge:** Person
- **Initials:** PW
- **Photo:** https://avatars.githubusercontent.com/u/5970214?v=4
- **Role:** Senior Software Developer — OpenValue; creator of the Spring AI AG-UI Java SDK, bringing the AG-UI protocol to Java/Spring AI
- **Links:** [GitHub](https://github.com/pascalwilbrink) · [Website](https://pascalwilbrink.github.io)

### Ricardo Zanini

- **Badge:** Person
- **Initials:** RZ
- **Photo:** https://avatars.githubusercontent.com/u/1538000?v=4
- **Role:** Senior Principal Software Engineer — Red Hat; creator of Quarkus Flow and a lead contributor to the CNCF Open Workflow Specification, bringing agentic workflow orchestration to Quarkus
- **Links:** [GitHub](https://github.com/ricardozanini) · [X](https://twitter.com/zaninirica)

---

## FAQ

Frequently asked questions about AI development on the JVM. Rendered as a Q&A list. Include matching `FAQPage` structured data in the page `<head>`.

### What is the best Java framework for building AI agents?
The most popular choices are Spring AI and LangChain4j. Spring AI is ideal if you're already in the Spring ecosystem, offering portable abstractions across 20+ model providers. LangChain4j provides a standalone library with three levels of abstraction, from low-level prompts to high-level AI Services. Other options include Google ADK for Java, Embabel, Akka Agents, and Koog, which now ships idiomatic Java APIs alongside its original Kotlin DSL — each with different strengths for specific use cases.

### Can Java run LLMs locally?
Yes. Projects like Jlama and jitLLM run Llama, Mistral, and other models directly on the JVM. Jlama uses Java's Vector API for SIMD-accelerated inference on CPU, while jitLLM leverages TornadoVM for GPU acceleration. For production deployments, ONNX Runtime Java supports hardware-accelerated inference across CUDA, DirectML, and CoreML.

### What is MCP and how does it work with Java?
The Model Context Protocol (MCP) is an open standard that lets AI assistants interact with external tools and data sources. The official MCP Java SDK, maintained by the Spring AI team, provides both client and server implementations with sync/async support and multiple transports (STDIO, Streamable HTTP; SSE deprecated as of 2.0). Helidon MCP and several frameworks also offer MCP support.

### Is Kotlin supported by Java AI frameworks?
Yes. Most Java AI frameworks run on any JVM language. Embabel is written in Kotlin with full Java interop, Koog from JetBrains now offers idiomatic APIs for both Kotlin and Java, and Tracy provides AI observability for Kotlin. LangChain4j and Spring AI work seamlessly from Kotlin code.

---

## Recent & Noteworthy Content, Communities, and Resources

### Java Conferences Tracker

- **Badge:** Community
- **Description:** Community-maintained calendar of all Java conferences worldwide
- **Links:** [Website](https://javaconferences.org/)

### Java Relevance in the AI Era

- **Badge:** Blog
- **Description:** RedMonk analysis of Java's position as agent frameworks emerge
- **Links:** [Article](https://redmonk.com/jgovernor/java-relevance-in-the-ai-era-agent-frameworks-emerge/)

### Awesome Spring AI

- **Badge:** Resource
- **Description:** Curated list of Spring AI resources, tools, and tutorials
- **Links:** [GitHub](https://github.com/spring-ai-community/awesome-spring-ai)

### Spring AI in Action (Manning)

- **Badge:** Book
- **Description:** Book by Craig Walls — comprehensive guide to building AI apps with Spring
- **Links:** [Book](https://www.manning.com/books/spring-ai-in-action)

### Understanding LangChain4j

- **Badge:** Book
- **Description:** Book by Antonio Goncalves — explore the fundamentals of AI, learn the history and evolution of AI models, and understand the core concepts of LangChain4j
- **Links:** [Book](https://www.amazon.com/Understanding-LangChain4j-2nd-agoncal-fascicles-ebook/dp/B0FDQVSLXK)

### AI Agents with Java (O'Reilly)

- **Badge:** Book
- **Description:** Early-release O'Reilly book by Java Champions Alex Soto Bueno, Markus Eisele, and Mario Fusco — building long-running, stateful agents on the JVM with zero-trust security, RAG, and multi-agent coordination using Quarkus, LangChain4j, and LangGraph4j
- **Links:** [Book](https://www.oreilly.com/library/view/ai-agents-with/0642572245856/)

### Applied AI for Enterprise Java Development (O'Reilly)

- **Badge:** Book
- **Description:** Book by Alex Soto Bueno, Markus Eisele, and Natale Vinto — prompt engineering, RAG, guardrails, fault tolerance, and enterprise AI architecture using Quarkus, LangChain4j, and vector stores
- **Links:** [Book](https://www.oreilly.com/library/view/applied-ai-for/9781098174491/)

### Production LangChain4j — Inside.java

- **Badge:** Resource
- **Description:** Advanced RAG, agentic workflows, and production tips from Devoxx Belgium
- **Links:** [Article](https://inside.java/2026/02/01/devoxxbelgium-production-langchain4j/)

### Google ADK Java Codelab

- **Badge:** Resource
- **Description:** Hands-on: build AI agents in Java with Google's ADK
- **Links:** [Codelab](https://codelabs.developers.google.com/adk-java-getting-started)

### Devoxx YouTube

- **Badge:** Videos
- **Description:** Thousands of conference talks on Java, AI, cloud, and architecture
- **Links:** [YouTube](https://www.youtube.com/@DevoxxForever)

### Coffee + Software

- **Badge:** Videos
- **Description:** Spring ecosystem, AI integration, and Java community
- **Links:** [YouTube](https://youtube.com/@coffeesoftware)

### Foojay Podcast: Java AI Revolution

- **Badge:** Resource
- **Description:** Agents, MCP, graph databases — developers navigate the AI revolution
- **Links:** [Podcast](https://foojay.io/today/foojay-podcast-86/)

### Building Java AI Agents with Spring AI (AWS Workshop)

- **Badge:** Workshop
- **Description:** Hands-on AWS workshop for building intelligent AI agents with Spring AI and AWS services, including deployment to EKS
- **Links:** [Workshop](https://catalog.workshops.aws/java-spring-ai-agents/en-US)

### AI & Java on Serverless Office Hours
- **Badge:** Livestream
- **Description:** James Ward and Julian Wood explore building AI-powered Java apps — MCP integration, agent architectures with AgentCore, GraalVM optimization for AI workloads, and secure auth patterns for AI services on serverless
- **Links:** https://www.youtube.com/watch?v=my2bQtHBUeY

### Java for an AI World — JavaOne 2026 Opening Keynote

- **Badge:** Videos
- **Description:** Opening keynote of JavaOne 2026, featuring Rod Johnson, Josh Long, and engineering leads from Oracle, Microsoft, NVIDIA, JetBrains, and Uber on Java's AI direction, including the GitHub Copilot SDK for Java
- **Links:** https://www.youtube.com/watch?v=3fLCOqpIfI0

### Bootiful Spring AI — Josh Long & James Ward @ Spring I/O 2026

- **Badge:** Videos
- **Description:** Talk from Spring I/O 2026 in Barcelona demystifying AI integration with Spring Boot — agentic patterns, Spring AI, and MCP integration
- **Links:** https://www.youtube.com/watch?v=nHnKReitDXc

### Java and AI in 2026 and Beyond — James Ward Interview

- **Badge:** Videos
- **Description:** 68-minute interview with James Ward on the Code With Ease channel, recorded at GIDS Bangalore — the Java AI landscape from Spring AI, LangChain4j, Koog, and Embabel to MCP, agent memory, RAG vs tools vs skills, and production deployment with AWS AgentCore
- **Links:** https://www.youtube.com/watch?v=-TWXNYRE0Q8

### Liberty LangChain4j Workshop

- **Badge:** Workshop
- **Description:** Hands-on, self-paced Open Liberty workshop that progresses from a simple chatbot to agentic systems using LangChain4j — prompt engineering, streaming, RAG, tool calling, MCP, guardrails/observability, and multi-agent supervisor patterns
- **Links:** [Workshop](https://openliberty.github.io/liberty-workshop-langchain4j/) · [Blog](https://openliberty.io/blog/2026/07/10/liberty-langchain4j-workshop.html)

### ScarfBench

- **Badge:** Resource
- **Description:** IBM Research's open benchmark for evaluating AI agents on enterprise Java framework migration — 102 applications and 204 tasks (~1,331 tests) covering Jakarta EE, Quarkus, and Spring, with a public leaderboard.
- **Links:** [GitHub](https://github.com/scarfbench/benchmark) · [Announcement](https://www.ibm.com/new/announcements/scarfbench-a-public-benchmark-for-java-framework-migration)

### Kotlin Benchmark for AI Coding Agents

- **Badge:** Resource
- **Description:** JetBrains' open benchmark for evaluating AI coding agents on real-world Kotlin tasks — 105 issues drawn from active open-source Kotlin repositories including ktlint, detekt, and ort, each requiring the agent to read an issue, navigate the project, and produce a patch that passes the project's tests. Public leaderboard, built on the Multi-SWE-bench methodology.
- **Links:** [Leaderboard](https://kotlinlang.org/benchmark/) · [GitHub](https://github.com/Kotlin/kotlin-swe-bench) · [Announcement](https://blog.jetbrains.com/kotlin/2026/07/introducing-the-kotlin-benchmark-evaluate-ai-coding-agents-on-real-world-kotlin-tasks/)

---

## Footer

"AI4JVM — Curating the Java AI ecosystem. Contributions welcome on [GitHub](https://github.com/jamesward/ai4jvm)."
