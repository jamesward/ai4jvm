# AI4JVM

Single-page website (`index.html`) — HTML + inline CSS, no build step. Published at https://ai4jvm.com.

Follow the `zen-of-websites`, `zen-of-maintenance` and `zen-of-projects` Skills (in https://github.com/jamesward/skills);
this file records only site-specific facts. The maintenance routine is `.factory/MAINTENANCE.md`.

## Spec

`SPEC.md` is the source of truth for all site content and structure. When updating the site:

News is the exception: `SPEC.md` lists each item's date and URL only. Its title and one-line summary
are written from the fetched page directly into `index.html` and `llms-full.txt` (the same text in both).

1. Update `SPEC.md` first with the new content, links, and descriptions
2. Then regenerate the published files from it:
   - `index.html`: the page itself
   - `llms.txt`: short index of the sections
   - `llms-full.txt`: every section and entry as Markdown
   - `feed.xml`: RSS 2.0 feed of the News list; run `python3 .factory/feed.py` after `index.html`
     changes (never edit it by hand)
   - `sitemap.xml`: `lastmod` equals the JSON-LD `dateModified` in `index.html`; bump both when
     content changes
3. Run `python3 .factory/check-site.py`. CI runs it too.

## Style Rules

- Keep descriptions concise (2-3 sentences) and factual
- Cards use badge classes: `badge-framework`, `badge-inference`, `badge-assistant`, `badge-resource`
- Each card has a title, description, and links (Docs, GitHub, Website, etc.)
- If a project is abandoned but still useful, note it in the description (e.g. "⚠️ No longer actively maintained"). Remove abandoned projects that are no longer useful.

## Fetching

- When needed use a browser tool to fetch web pages
- **Never infer or guess page contents from URLs.** Always fetch the actual page content (via web search, browser tool, or other means) before writing titles, descriptions, or summaries. If a direct fetch fails, use web search to find the content.

## Release sources

The projects whose releases the News section and the frameworks list track (`.factory/MAINTENANCE.md`
step 4 checks every row). The Project column is the `SPEC.md` heading; releases are at
`https://github.com/<repo>/releases`. When you start tracking a project, add a row. When coordinates stop
resolving, find the new ones in the project's README or release notes and fix the row.

| Project | Maven coordinates | GitHub repo | Notes |
|---|---|---|---|
| Spring AI | `org.springframework.ai:spring-ai-model` | `spring-projects/spring-ai` | Maven Central can get a version before its GitHub tag, release page or spring.io post (`2.1.1` was there on Dec 17, 2026 with none of the three). It gets a News item once a release page or announcement gives its date and notes. When both exist, the spring.io post is usually the more informative source (it lists the CVEs), and the item takes the post's date (`2.1.1`: release page Dec 17 22:08 UTC, post Dec 18) |
| LangChain4j | `dev.langchain4j:langchain4j` | `langchain4j/langchain4j` | A minor release also gets a highlights post, `https://docs.langchain4j.dev/blog/langchain4j-<major>-<minor>/`, more readable than the GitHub notes: link it when it exists (`1.26.0`). Patch releases link the GitHub release |
| Embabel | `com.embabel.agent:embabel-agent-api` | `embabel/embabel-agent` | |
| Google ADK for Java | `com.google.adk:google-adk` | `google/adk-java` | The GitHub release can come before Maven Central (`v2.0.1`: release page Dec 18, 2026 16:02 UTC, its pom still a 404 minutes later). The release page's date and notes are enough for the News item |
| Google ADK for Kotlin | `com.google.adk:google-adk-kotlin-core` | `google/adk-kotlin` | |
| Quarkus LangChain4j | `io.quarkiverse.langchain4j:quarkus-langchain4j-core` | `quarkiverse/quarkus-langchain4j` | 1.x stable and 2.0 pre-releases are published side by side |
| Quarkus Flow | `io.quarkiverse.flow:quarkus-flow` | `quarkiverse/quarkus-flow` | |
| LangChain4j-CDI | `dev.langchain4j.cdi:langchain4j-cdi-core` | `langchain4j/langchain4j-cdi` | The release post on `langchain4j.github.io/langchain4j-cdi` is more readable than the GitHub notes. Old `langchain4j-cdi-0.0.x` tags sort after the plain version tags |
| Micronaut LangChain4j | `io.micronaut.langchain4j:micronaut-langchain4j-core` | `micronaut-projects/micronaut-langchain4j` | |
| Helidon LangChain4j | `io.helidon.integrations.langchain4j:helidon-integrations-langchain4j` | `helidon-io/helidon` | Versioned with Helidon 4.x; the repo also tags other Helidon lines. The 27.x line (27.0.0 to 27.0.2, Sep to Nov 2026) doesn't publish this artifact, so `sort -V` of the tags ends at 27.x: compare the 4.x tags (`grep '^4\.'`). A new 4.x tag gets a News item only once Maven Central has `helidon-integrations-langchain4j` at that version (`4.5.8` was tagged Dec 15, 2026 16:00 UTC and was still a 404 there 15 minutes later; it was there a day later). Date the item by the GitHub release page, not the tag (`4.5.8`'s release page says Dec 16) |
| MCP Java SDK | `io.modelcontextprotocol.sdk:mcp` | `modelcontextprotocol/java-sdk` | |
| A2A Java SDK | `org.a2aproject.sdk:a2a-java-sdk-client` | `a2aproject/a2a-java` | Not `io.github.a2asdk`, which stopped at 1.0.0.Alpha3 |
| Koog (JetBrains) | `ai.koog:koog-agents-jvm` | `JetBrains/koog` | |
| AgentScope Java | `io.agentscope:agentscope-core` | `agentscope-ai/agentscope-java` | Pre-release tags change case (`v2.1.0-BETA1`, `v2.1.0-beta2`). A beta gets a News item only if it was published after the latest stable release (`2.1.0-beta2`, Dec 7, 2026, does) |
| LangGraph4j | `org.bsc.langgraph4j:langgraph4j-core` | `langgraph4j/langgraph4j` | Maintains 1.8.x and 1.9.x; GitHub's "Latest" can be the older line. Maven Central can lag GitHub releases by days: also check the releases page, and take the year from the tag. The changelog heading can be a day after the release page (`v1.9.17`: Dec 31 and Dec 30, 2026): use the release page's date. The `CHANGELOG.md` at a tag ends at the release before it, so read the notes on the release page |
| Spring AI Alibaba | `com.alibaba.cloud.ai:spring-ai-alibaba-agent-framework` | `alibaba/spring-ai-alibaba` | Maven Central has builds with no GitHub release or tag (`1.1.2.4-security-fix`, Sep 16, 2026). These get no News item. Use the newest GitHub release |
| Semantic Kernel (Java) | `com.microsoft.semantic-kernel:semantickernel-api` | `microsoft/semantic-kernel-java` | GitHub releases lag Maven Central; tags are `java-<version>`. `1.5.0` (Apr 23, 2026, Maven Central) has no tag or release |
| Akka Agents | none on Maven Central | `akka/akka-sdk` | `io.akka:akka-javasdk` is only on `repo.akka.io`, which needs a token; use GitHub releases |
| Anthropic Java SDK | `com.anthropic:anthropic-java` | `anthropics/anthropic-sdk-java` | |
| OpenAI Java SDK | `com.openai:openai-java` | `openai/openai-java` | |
| Google Gen AI Java SDK | `com.google.genai:google-genai` | `googleapis/java-genai` | |
| MCP Toolbox Java SDK | `com.google.cloud.mcp:mcp-toolbox-sdk-java` | `googleapis/mcp-toolbox-sdk-java` | The changelog heading can be a day before the release page (`v1.1.0`: Dec 22 and Dec 23, 2026): use the release page's date |
| TornadoVM | `io.github.beehive-lab:tornado-api` | `beehive-lab/TornadoVM` | Versions carry a JDK suffix (`8.1.0-jdk22plus` is tag `v8.1.0`). GitHub releases can come before Maven Central (`v8.3.0`, Dec 10, 2026) |
| Deep Java Library (DJL) | `ai.djl:api` | `deepjavalibrary/djl` | GitHub releases can lag Maven Central: a version with no GitHub tag or release yet gets no News item until the release page exists |

## Publishing

- Every push to `main` is deployed: an AWS CodeBuild project (defined in `jamesward/domains` through
  `cfn-pkl-extras`' `staticSite`) syncs the repo to S3 and invalidates CloudFront.
- `.slugignore` lists files that are not published (one glob per line). Add any new non-site file to it.
- Contributions arrive as PRs, often from forks. The maintenance routine reviews them against
  `CONTRIBUTING.md`, regenerates the site, and merges or escalates (see `.factory/MAINTENANCE.md`).
  There are no slash-command workflows any more. Maintainer comments such as `/review`, `/regen` or
  `/update` are handled on the next routine run.

## Agent readiness

isitagentready level 2 (Bot-Aware) is the expected result. These failing checks are accepted. The routine reports only failures outside this list:
linkHeaders and markdownNegotiation (they need CloudFront changes in `jamesward/domains`), dnsAid (DNS),
searchForAgents, apiCatalog, mcpServerCard, a2aAgentCard, agentSkills, webMcp, ard, personalAgentProtocol
(the site has nothing to advertise), and the auth checks (oauthDiscovery, oauthProtectedResource, authMd).
webMcp's result flips between runs with no site change; treat a pass or a fail as expected.

## Exceptions to zen-of-projects

- No build tool, and no MCP server besides `skills` (in `.mcp.json`), which the routine reads the Skills
  from (see `.factory/MAINTENANCE.md` step 1).
- CI only runs the structural checks in `.factory/check-site.py`. Content quality is judged by the
  routine.
