1:"$Sreact.fragment"
2:I[87172,["/_next/static/chunks/0eo53vsr6vl5l.js"],"default"]
3:I[12888,["/_next/static/chunks/0eo53vsr6vl5l.js"],"default"]
7:I[59145,["/_next/static/chunks/0eo53vsr6vl5l.js"],"default",1]
4:Tb00f,# GLAMMBOX CORE v7 — AI-to-AI Tech Spec

**Type:** dense machine-loadable. No narrative. No marketing voice. Every claim cites a file path, invariant ID, or live verification command.
**Version:** 7.0 · **Date:** 2026-05-12 · **Author:** Claude Opus 4.7 (1M context)
**Companion:** `ref/glammbox-corev5.md` (human-readable v5), `ref/glammbox-corev6.md` (prior AI-to-AI v6 — superseded).
**Authority:** when v7 disagrees with v6, v7 wins. When either disagrees with `tmp/verified-facts.json`, that wins. When verified-facts disagrees with live runtime, run `scripts/integrity/audit.py --gate` to reconcile.
**Loader contract:** read once, cache. Section IDs stable: `[L0]..[L9] + [APPENDIX-A..G]`.
**Eval contract:** sections include `eval_probe` blocks — concrete commands a peer model can run to verify each claim. Hallucination detection via INV-55.

---

## [SPEC_META]

```yaml
spec_meta:
  classification: "private_operator_spec"
  external_sharing: "prohibited_without_redaction"
  generator: "manual (Claude Opus 4.7, after exhaustive flaw audit)"
  generated_at: "2026-05-12T23:50:00-04:00"
  openclaw_version: "2026.5.7"
  workspace_root: "/home/austi/.openclaw/workspace"
  config_root: "/home/austi/.openclaw"
  intended_consumers:
    - "anthropic/claude-opus-4-7"
    - "anthropic/claude-sonnet-4-6"
    - "openai-codex/gpt-5.5"
    - "xai/grok-4.3"
    - "google/gemini-3.1-pro-preview"
  truth_hierarchy_on_disagreement:
    1: "tmp/verified-facts.json (runtime cache; updated by audit.py)"
    2: "~/.openclaw/openclaw.json (live gateway config)"
    3: "engine/model-routing.json (chain routing)"
    4: "engine/dna/compact/main-compact.md (Director iron rules + anti-hall contract)"
    5: "this file (ref/glammbox-corev7.md)"
  ai_to_ai_protocol_version: "7.0"
  prior_versions: ["v5 (2026-04-15)", "v6 (2026-05-04)"]
  prior_spec_sha:
    # FIX-8 (codex review 2026-05-13): pin v6 hash so tamper-detection is possible.
    v6_sha256: "e82fe16d8695813f6a93bdd6287760d5e70b08b179d9fe9c969e60c2ba82240d"
    v6_file: "ref/glammbox-corev6.md"
  changelog_from_v6:
    structural:
      - "namespace collision fixed (brain layers now layer_1..layer_7, not L0..L9 collision)"
      - "stage count contradiction cleared (0.5 + 1-7, deploy is stage 7)"
      - "iron rules in DNA — 4 numbered + inline glosses in L7"
      - "spec_meta block at top with truth_hierarchy + intended_consumers"
      - "qdrant counts backed by eval_probes (no snapshot footgun)"
      - "voice stack updated to xAI Grok Voice (was stale VibeVoice in v6)"
    new_capabilities:
      - "eval_probe blocks per section (peer-model self-verification)"
      - "[L9] VERIFICATION RUN (10-command self-test for fresh model loaders)"
      - "[APPENDIX-G] CROSS-MODEL EVAL HOOKS (confabulation red-flags taught at the spec level)"
      - "MEMORY split (stable prefix / live tail) reflected in [L3] layer_5"
      - "domain-loader regex + typo normalization in [L3] layer_4"
      - "anti-hallucination contract enforcement in [L7]"
      - "post-2026-05-12 flaw audit fixes (FL1-FL10) tabulated in [APPENDIX-D]"
```

---

## [L0] IDENTITY + HARDWARE + STACK

```yaml
operator:
  name: Pat
  age: 53
  locale: Quebec (Drummondville)
  language: English with agents · French with wife Stéphanie · bilingual FR+EN on client sites (Quebec law)
  channel_primary: telegram (chat_id 8556820363)
  channel_voice: xAI Grok Voice realtime (voice_id=leo) — on-demand only
  bot: "@Elon_a_drum_bot"

hardware:
  os: "WSL2 Ubuntu on Linux 6.6.114.1-microsoft-standard-WSL2 x64"
  node_runtime: "node 22.22.1"
  gpu: "NVIDIA RTX 3080 (10 GB VRAM)"
  storage_local: "~/.openclaw (config) + ~/.openclaw/workspace (knowledge)"
  storage_planned: "2 TB SSD (incoming, per Pat memory project_ops_intel)"

stack:
  runtime: "OpenClaw 2026.5.7"
  gateway:
    bind: "ws://127.0.0.1:18789 (loopback only)"
    pid: 1103876
    service: "systemd --user openclaw-gateway"
    health_probe: "openclaw status (Gateway service line)"
  brain:
    qdrant: "http://localhost:6333 (4 collections: knowledge=93k, code=10k, memory=4.6k, hall-of-fame=15)"
    neo4j: "http://localhost:7474 (entity-relationship graph)"
    ollama: "local (mistral-nemo:12b, gemma3:4b, nomic-embed-text)"
  build:
    framework: "Next.js 16 + Tailwind v4 + Shadcn/UI"
    motion: "GSAP + Lenis (smooth scroll) + ScrollTrigger"
    deploy: "Vercel (scope blade-claw)"
    npm_only: true
  voice:
    tts: "xAI Grok Voice realtime (voice_id=leo) via local proxy on :8766"
    proxy_file: "scripts/voice/chatterbox-server.py (legacy filename; routes to xAI)"
    stt: "Whisper large-v3-turbo (via OpenClaw Telegram plugin)"
    auto_fire: false  # voice on demand only
  # FIX-7 (codex review 2026-05-13): system-wide badge constant. Any agent
  # emitting a Telegram message uses the family badge of the live chair.
  badge_emoji_by_provider:
    anthropic:    "🧠"
    xai:          "🔥"
    openai:       "✨"
    openai-codex: "✨"
    google:       "🍌"
    ollama:       "🦙"
  badge_rule: "First char of every reply = live chair badge. ONE per reply. ☯️ (Pat) and 👑 (Opus) are NOT chair badges."

eval_probe:
  - "openclaw status   # confirms version, gateway pid, agents count"
  - "curl http://localhost:6333/collections   # confirms Qdrant green"
  - "curl http://localhost:7474   # confirms Neo4j responsive"
  - "ls -la /home/austi/.openclaw/openclaw.json   # confirms config exists"
```

---

## [L1] AGENT REGISTRY (10 agents · post-J8 trim 2026-05-12)

```yaml
agents:
  - id: main
    role: "Director / Jarvis chair / orchestrator"
    primary_model: "openai-codex/gpt-5.5 (via Codex OAuth, $0 incremental)"
    fallbacks: [openai/gpt-5.5, anthropic/claude-sonnet-4-6, anthropic/claude-opus-4-7, xai/grok-4.3, xai/grok-4.20-0309-non-reasoning]
    exec_security: full
    chair: "tier-1 only (Sonnet 4.6 / Grok 4.20 / Opus 4.7 / GPT 5.5)"
    # FIX-7 (codex review 2026-05-13): badge_emoji is a SYSTEM-wide constant, not
    # per-agent. Promoted to [L0].stack.badge_emoji_by_provider.

  - id: intel
    role: "chain stage 1 · research · X/social/competitor scanning"
    primary_model: "xai/grok-4.3"
    fallbacks: [openai/gpt-5.5, google/gemini-3.1-pro-preview, anthropic/claude-sonnet-4-6, xai/grok-4.20-0309-non-reasoning]
    exec_security: deny

  - id: content
    role: "chain stage 2 · bilingual FR/EN copywriting"
    primary_model: "openai/gpt-5.5"
    fallbacks: [google/gemini-3.1-pro-preview, xai/grok-4.20-0309-non-reasoning, anthropic/claude-sonnet-4-6]
    exec_security: deny

  - id: media
    role: "chain stage 3 · image prompts + image_generate"
    primary_model: "openai/gpt-5.5"
    fallbacks: [anthropic/claude-sonnet-4-6, xai/grok-4.3]
    exec_security: deny
    image_chain:
      primary: "google/gemini-3.1-flash-image-preview (Nano Banana 2 · stable since 2026-05-12 flip)"
      fallback_1: "google/gemini-3-pro-image-preview (Nano Banana Pro · capacity-constrained Preview tier)"
      fallback_2: "xai/grok-imagine-image-pro"

  - id: vision-architect
    role: "chain stage 4 · design + page.tsx + globals.css + useAnimations.ts"
    primary_model: "anthropic/claude-sonnet-4-6"
    fallbacks: [openai/gpt-5.5, anthropic/claude-opus-4-7, xai/grok-4.3, google/gemini-3.1-pro-preview]
    exec_security: deny

  - id: code-surgeon
    role: "chain stage 5 · TypeScript syntax fixes only (never redesign)"
    primary_model: "openai/gpt-5.5"
    fallbacks: [anthropic/claude-opus-4-7, anthropic/claude-sonnet-4-6, xai/grok-4.3]
    exec_security: full   # needs tsc/npm build

  - id: validator
    role: "chain stage 6 · code QA + visual scoring (codex visual)"
    primary_model: "openai/gpt-5.5"
    fallbacks: [anthropic/claude-sonnet-4-6, google/gemini-3.1-pro-preview, xai/grok-4.3, anthropic/claude-opus-4-7]
    exec_security: deny
    threshold: ">= 7.0/10 PASS · < 7.0 FAIL"

  - id: design-reviser
    role: "fix-iter visual reviser (post-validator, before re-evaluation)"
    primary_model: "anthropic/claude-opus-4-7"
    fallbacks: [anthropic/claude-sonnet-4-6, openai/gpt-5.5, xai/grok-4.3]
    dispatch: "claude_max OAuth shim (NOT openclaw agent CLI) — Studio chain calls _call_design_agent → _call_claude_max"
    visual_fed: true
    images_attached: 6  # desktop full + mobile full + 4 desktop scroll frames

  - id: mechanic
    role: "system maintenance · crons · file ops"
    primary_model: "xai/grok-4.20-0309-non-reasoning"
    fallbacks: [openai/gpt-5.5, anthropic/claude-sonnet-4-6]
    exec_security: "safe-bins (allowlist of bash, python3, curl, grep, find, ls, cat, head, tail, wc, awk, sed, chmod, mkdir, mv, cp, rm, git, systemctl, journalctl, docker, ollama, jq)"

  - id: ollama
    role: "offline-survival fallback (sandboxed)"
    primary_model: "ollama/mistral-nemo:12b"
    fallbacks: [xai/grok-4.20-0309-non-reasoning, anthropic/claude-sonnet-4-6]
    sandbox: { mode: "all" }   # S2 fix 2026-05-12: small model can't escape
    tools: [read, message]      # no web, no mutate, no spawn

parked_agents:
  - id: optimizer
    parked_at: "2026-05-12 (J8 trim)"
    replacement: "validator covers SEO/perf/a11y"
  - id: grok
    parked_at: "2026-05-12"
    replacement: "intel (which uses xai/grok-4.3)"
  - id: gemini
    parked_at: "2026-05-12"
    replacement: "_call_gemini_visual() in scripts/studio/studio_run.py directly"
  - id: opus
    parked_at: "2026-05-12"
    replacement: "claude_max OAuth shim (scripts/specialists/claude_max.py)"

eval_probe:
  - "openclaw status   # 'Agents: 10' line"
  - "python3 -c \"import json; d=json.load(open('/home/austi/.openclaw/openclaw.json')); print(len(d['agents']['list']))\"  # returns 10"
```

---

## [L2] CHAIN (Studio · `scripts/studio/studio_run.py`)

```yaml
chain:
  version: "v2.3.0 with preflight SHA gate"
  entry_point: "python3 scripts/studio/studio_run.py run <slug> --force"
  stages:
    # FIX-1 (codex review 2026-05-13): stage 0.5 was orphaned in v7 — listed as
    # "preflight-architect" but no such agent in registry. It's a SCRIPT, not
    # an agent. Studio runs it before stage 1; output loaded by _load_architect_contract.
    "0.5": "preflight-architect SCRIPT (scripts/chain/preflight-architect.py · writes tmp/preflight-architect-<slug>-*.md · sets required_patterns + forbidden_patterns + pat_preview_required for the rest of the chain). NOT an agent."
    1:     "intel agent (Grok 4.3 primary + Perplexity in parallel)"
    2:     "content agent (GPT-5.5 bilingual FR/EN copy)"
    3:     "media agent → openclaw capability image generate (Nano Banana 2 primary, fallback chain in _call_image_generate)"
    4:     "vision-architect agent (Sonnet 4.6 design + code generation)"
    5:     "code-surgeon agent (GPT-5.5 TypeScript-only fixes)"
    6:     "validator agent + _call_codex_visual (6-image multimodal critique)"
    7:     "deploy SCRIPT (scripts/deploy.sh via Vercel)"

  event_verbs:
    stage-artifact-ok: "artifact exists at stage 1-5 (NOT a quality claim)"
    stage-quality-ok:  "validator score >= 7.0 (only stage 6)"
    stage-pass:        "DEPRECATED — was conflating artifact existence with quality"
    deploy-blocked:    "validator < 7.0 OR Pat-eye preview rejected"
    chain-complete:    "stage 7 deploy receipt received"

  fix_loop:
    default_max_iters: 3   # bumped from 1 on 2026-05-11 after visual-fed reviser shipped
    regression_guard:
      enabled: true
      threshold: 0.1       # if iter N+1 score < (best_score - 0.1), abort + restore best stage-4 artifact
    flat_score_guard:
      enabled: true
      threshold: 0.1       # 2 consecutive iters within ±0.1 → abort
    fix_agent: "design-reviser (Opus 4.7 via claude_max OAuth)"
    images_to_reviser: 6   # desktop full + mobile full + 4 desktop scroll frames

  visual_validator:
    primary: "_call_codex_visual (Codex CLI 0.130+ with --image flags, GPT-5.5 vision, $0 OAuth)"
    fallback: "_call_gemini_visual (gemini-2.5-pro multimodal via openclaw capability)"
    text_only_backstop: "_call_claude_max (Opus, text-only, when both visual paths fail)"
    images_captured:
      - desktop_full_page: "1440x<height>"
      - mobile_full_page:  "390x844"
      - desktop_scroll_frames: "1440x900 @ 0% / 33% / 66% / 100%"
      - mobile_scroll_frames:  "390x844 @ 0% / 33% / 66% / 100%"
    motion_capture: "WebM video of desktop scroll + ScrollTrigger inventory JSON"

  # FIX-2 (codex review 2026-05-13): the entries below are OBSERVED EXAMPLES,
  # NOT canonical spec contracts. A loader reading these in 30 days must not
  # treat the dollar figures as guaranteed costs. Live cost-of-record source:
  # tmp/chain-events.jsonl + per-run stage trace `cost_usd` fields.
  observed_examples_as_of: "2026-05-12 (illustrative; subject to provider pricing changes)"
  observed_examples:
    maison_glammcakes_2026_05_11:
      base_chain: "$0.30-0.85"
      fix_iter_1: "$1.16 (Opus 4.7 + 6 images)"
      fix_iter_2: "$1.07"
      lift_pattern: "+1.67 → +1.33 (cumulative +3.0)"
    elektrik_x_2026_05_12:
      base_chain: "~$0.85"
      fix_iter_1: "$0.95 (regression — -0.33 score)"
      regression_aborted: true
      finding: "visual-fed lift is probabilistic, not deterministic"

eval_probe:
  - "grep -E 'def stage_[0-9_]+_real|stage-artifact-ok|max_fix_iterations' scripts/studio/studio_run.py | head -20"
  - "ls tmp/chain-events.jsonl   # presence confirms chain telemetry alive"
  - "tail -1 tmp/chain-events.jsonl | python3 -m json.tool"
```

---

## [L3] BRAIN ARCHITECTURE (post-2026-05-12 flaw audit)

```yaml
brain_layers:
  layer_1_vector:
    store: "Qdrant"
    collections:
      knowledge:    { points: 93424, primary_use: "documents + facts" }
      code:         { points: 9972,  primary_use: "scripts + DNA + specs" }
      memory:       { points: 4628,  primary_use: "daily logs + dreams" }
      hall-of-fame: { points: 15,    primary_use: "approved high-confidence facts" }
    embedding_model: "nomic-embed-text (local, free)"

  layer_2_graph:
    store: "Neo4j"
    schema: "ref/brain-schema.md"
    entity_types: ["Person", "Place", "Event", "Fact", "Project", "Decision"]
    relationship_types: ["WORKS_ON", "MENTIONS", "INTERESTED_IN", "CONTEXT", "DECIDED"]
    f11_filter: "stop-words removed before keyword match (no generic Pat-WORKS_ON triples)"

  layer_3_canonical_fallback:
    file: "scripts/brain/unified-search.py"
    function: "apply_canonical_fallback"
    behavior: "when vector search returns weak hits (top_score < 0.50), inject curated source paths"
    f3_confidence_gating: "scores 0.55-0.95 by keyword density (was blanket 1.0 → confabulation ammo)"
    fallback_classes:
      - pat_life:        ["pat-life-profile.md", "brain/capsules/pat-*.md (5)"]
      - system_fact:     ["tmp/verified-facts.json"]
      - model_routing:   ["openclaw.json", "engine/model-routing.json"]
      - agent_behavior:  ["SOUL.md", "CLAUDE.md", "engine/dna/compact/main-compact.md", "AGENTS.md"]
      - websites:        ["clients/<slug>/PROJECT.md + V*-CONTEXT.md"]
      # F9 additions 2026-05-12:
      - domain_packs:    ["memory/_domains/*.md (7)"]
      - fresh_reports:   ["cowork/FOUNDATION-* + JARVIS-* + IMPLEMENTATION-* + naming"]
      - pat_facts_json:  ["brain/mind/pat-model.json"]

  layer_4_domain_loader:
    file: "scripts/jarvis/domain-loader.py"
    function: "topic-detect → lazy-load curated pack"
    domains:
      - fishing:        "memory/_domains/fishing.md"
      - family:         "memory/_domains/family.md"
      - studio:         "memory/_domains/studio.md"
      - system:         "memory/_domains/system.md"
      - health:         "memory/_domains/health.md"
      - stephanie-msk:  "memory/_domains/stephanie-msk.md (privacy-fenced)"
      - quebec-legal:   "memory/_domains/quebec-legal.md"
    typo_normalization:  # F6 2026-05-12
      stefani → stéphanie
      muski → muskie
      garmen → garmin
      saint pyer → saint-pierre
      appat du norde → appât du nord
      prince craft → princecraft
      ch[ou]s → chu sherbrooke
    f8_priority: "domain packs prepended to unified-search results at score=0.99 (always lead vectors)"

  layer_5_memory_files:
    stable_prefix:
      file: "MEMORY.md"
      cache_behavior: "hash STABLE — only changes on operator edit. Prompt cache hits."
    dynamic_tail:
      file: "MEMORY-LIVE.md"
      writers: ["scripts/brain/live-context.py (5-min cron)", "scripts/brain/inbound-brain-hook.py (per inbound)"]
      f1_fix: "live-context.py preserves DOMAIN PACKS + LAST BRAIN SEARCH sections from hook"
    daily_logs: "memory/2026-*.md"
    session_summaries: "memory/session-summaries/YYYY-MM-DD.md (FL9 2026-05-12)"

  layer_6_provenance:
    helper: "scripts/brain/memory-write.py (MemCubes-style metadata)"
    log: "memory/_provenance.jsonl"
    enforcement: "INV-55 (brain-receipt-claim discipline)"
    receipt_id_format: "brain-receipt-YYYYMMDD-HHMMSS-3hex"

  layer_7_staleness:
    tagger: "scripts/brain/staleness-tag.py"
    output: "memory/_staleness-index.json"
    lanes: { hot: "<7d", warm: "7-30d", archive: ">30d" }
    f4_scan_roots: ["memory/", "brain/mind/dreams/", "brain/mind/deep-dreams/", "brain/mind/inner-voice/", "brain/departments/", "cowork/"]
    counts_2026_05_12: { hot: 121, warm: 363, archive: 350 }

eval_probe:
  - "python3 scripts/brain/unified-search.py 'Pat age' --limit 3 --no-receipt   # should hit pat-life-profile or capsule"
  - "python3 scripts/jarvis/domain-loader.py 'muski lac saint pyer' --full   # typo-normalized fishing pack load"
  - "python3 scripts/integrity/brain-ingest-audit.py   # weekly gap detector"
```

---

## [L4] INGESTION (feed-all.py + hooks)

```yaml
ingestion_engine:
  file: "scripts/brain/feed-all.py"
  cron: "20 3 * * * America/Toronto (FL2 2026-05-12 · was missing, now exists)"
  state_file: "tmp/brain-feed-all-state.json (SHA256 per path)"
  change_detection: "file SHA256 vs state file"

scan_paths:
  knowledge_collection:
    - "brain/departments/{craft,market,world,life,operations,laws,school,family,health,finance-personal}/knowledge/**/*.md"
    - "CLAUDE.md, SOUL.md, DECISIONS.md, USER.md, IDENTITY.md, AGENTS.md (FL5 2026-05-12)"
    - "memory/pat-life-profile.md"
    - "brain/capsules/pat-{core,family,business,fishing,web-style}.md"
    - "ref/*.md, clients/**/*.md, docs/**/*.md"
    - "memory/nomad-brain/**/*.md"
    - "tmp/{brief-*.md, director-*.md, intel-*.json, content-*.json}"
    - "cowork/*.md"
    - "style-research/**/*.md"
    - "brain/mind/episodes/*.json"
    # FL1-FL6 additions 2026-05-12:
    - "memory/_domains/*.md (7 packs)"
    - "memory/oura-today.md"
    - "memory/family/stephanie/msk-weekly/*.md"
    - "agents/*/AGENTS.md (per-agent chain-mode preamble)"
    - "memory/session-summaries/*.md (FL9)"

  code_collection:
    - "components/library/*.md, engine/dna/*.md, engine/dna/compact/*.md"
    - "specs/**/*.md, data/genomes/*.json"

  memory_collection:
    - "memory/2026-*.md (daily logs)"
    - "brain/mind/dreams/*.md, brain/mind/deep-dreams/*.md, brain/mind/inner-voice/**/*.md"
    - "data/dreams/*.md"

hooks:
  inbound_brain_hook:
    file: "scripts/brain/inbound-brain-hook.py"
    trigger: "on every inbound Telegram message"
    writes: "MEMORY-LIVE.md ## LAST BRAIN SEARCH + ## DOMAIN PACKS"
    domain_loader_integration: true   # FL/J2 2026-05-11

  live_context:
    file: "scripts/brain/live-context.py"
    cron: "every 5 minutes (kind=every, every: 300000ms)"
    writes: "MEMORY-LIVE.md LIVE CONTEXT block"
    f1_preserves: ["## LAST BRAIN SEARCH", "## DOMAIN PACKS"]

privacy_fence:
  files_excluded_from_ingestion:
    - "memory/family/stephanie/private/*"   # Stéphanie's specific medical info
    - "brain/mind/brain-gate-logs/*"        # receipt log volume
    - ".env"                                # secrets
    - "credentials/*"                       # Telegram tokens etc

eval_probe:
  - "python3 scripts/integrity/brain-ingest-audit.py --by-dir   # surfaces every uncovered file"
  - "python3 scripts/brain/feed-all.py --dry-run   # what would be ingested next"
```

---

## [L5] CRONS (13 enabled · post-2026-05-12 additions)

```yaml
crons_by_schedule:
  every_30m:
    - "GLAMMBOX Resurrector"
  every_6h:
    - "Proactive Initiative Engine"
  "0 2 * * *":
    - "Muskie St-Lawrence Intel — World/Fishing → brain/departments/world/knowledge/fishing/"
  "0 3 * * *":
    - "Memory Dreaming Promotion"
  "20 3 * * *":
    - "Nightly Brain Feed-All (FL2 2026-05-12)"
  "30 6 * * *":
    - "Morning Anticipation Brief v3 → multiple brain/ + pat-model + memory/nomad-brain/msk-disease-research.md"
  "45 6 * * *":
    - "Oura Daily Health Fetch (FL2-pre · oura-daily-pipeline.sh wrapper)"
  "0 9 * * *":
    - "Daily OpenClaw Intel Report (FL7 2026-05-12 · now saves to brain/departments/operations/knowledge/systems/daily-openclaw-intel-YYYY-MM-DD.md)"
  "0 23 * * *":
    - "Nightly Dual-Source Intel → brain/departments/world/knowledge/news/intel-light-scan-YYYY-MM-DD.md"
  "50 23 * * *":
    - "Daily Session Summary (FL9 2026-05-12 · digest chats → memory/session-summaries/YYYY-MM-DD.md)"
  "0 1 * * 1":
    - "Designer Trend Pulse (writes engine/dna/designer-trend-current.md → feed-all scans engine/dna/*)"
  "0 4 * * 0":
    - "Weekly Deep Dream → brain/mind/deep-dreams/visions.json"
  "0 5 * * 0":
    - "Weekly Integrity Soak (X2 2026-05-11 · audit.py --weekly forensic+hygiene)"
  "0 6 * * 0":
    - "Weekly Brain Ingest Audit (FL10 2026-05-12 · alerts on un-indexed files)"

eval_probe:
  - "openclaw cron list   # confirms 13 enabled"
  - "python3 scripts/jarvis/cron-truth-audit.py --days 3   # last 3 days of runs per cron"
```

---

## [L6] INTEGRITY (audit.py + INVs)

```yaml
audit:
  entry_point: "python3 scripts/integrity/audit.py [--gate|--full|--core|--forensic|--hygiene|--weekly]"
  lanes:
    core:     "24 invariants · daily startup gate · MUST PASS for any chain run"
    forensic: "18 invariants · soft severity · scans for claim-receipt drift, banned-route attempts"
    hygiene:  "12 invariants · weekly · stale spec, model health, source-truth metadata"
    weekly:   "forensic + hygiene combined (X2 2026-05-11)"
  gate_status: "59/59 PASS as of 2026-05-12 (sustained across foundation + flaw audit)"

key_invariants:
  INV-01:  "openclaw.json ↔ model-routing.json sync (agent primary + fallbacks)"
  INV-15:  "tool-allowlist.json must list all active agents"
  INV-17:  "openclaw.json agents[].tools.alsoAllow matches allowlist"
  INV-18:  "openclaw.json schema valid"
  INV-19:  "claim-receipt discipline (forensic; surfaces high-risk confabulations)"
  INV-22:  "preflight SHA gate before chain spawns"
  INV-32:  "invariants.py self-SHA checksum (tamper detection)"
  INV-39:  "per-agent AGENTS.md HARD-CLOSED v2 preamble"
  INV-52:  "cross-client design-file isolation (no SHA collision)"
  INV-54:  "image_generate prompt:str required"
  INV-55:  "brain-receipt-claim discipline (Law #1 enforcement)"
  INV-56:  "banned-model-route discipline"
  INV-57:  "corev6/corev7 spec freshness (hygiene)"
  INV-60:  "current-truth per-client validation"
  INV-61:  "task-envelope discipline (TASK_ACK on chain handoffs)"

sli_gates:
  MS-8: "memory canonical fallback in unified-search.py — blocks 'I don't know' before fallback fires"
  WS-1: "website-preflight.py exit 0 required for 'done' claim"
  WS-2: "website-coverage check"
  WS-3: "website-vision-review (codex visual)"

eval_probe:
  - "python3 scripts/integrity/audit.py --gate   # exit 0 = 59/59 PASS"
  - "python3 scripts/integrity/audit.py --weekly | tail -3   # forensic + hygiene summary"
```

---

## [L7] ANTI-HALLUCINATION CONTRACT (DNA · auto-loaded every Director turn)

```yaml
contract_file: "engine/dna/compact/main-compact.md"
born: "2026-05-11 (after 6-hour fabricated-success Telegram session)"
loaded_per_turn: true
rules:
  1: "Verify-before-claim model swap. Never say 'X set as main' without running 'openclaw models' and reading 'Default:' line. Refuse invented model IDs ('Goldex 5.5' etc)."
  2: "No fake MEDIA:./ audio syntax. To deliver audio: write real mp3/ogg to disk → curl POST /sendVoice. If TTS broken and no file written, say so."
  3: "Verify-before-claim chain stage. Never say 'Stage N complete' without reading tmp/chain-events.jsonl and confirming PASS verdict."
  4: "Receipts not boilerplate. Cite output / path / fact ID — never 'Confirmed/Ready/Done'. Surface real errors, don't smooth over."

enforcement:
  INV-19: "answer-citation discipline (forensic scan for confabulations)"
  INV-55: "brain-receipt-claim discipline (every fact-claim needs a fresh receipt)"
  brain_first_sentinel: "scripts/integrity/brain-first-sentinel.py (silent on healthy; banner on real failure)"
```

---

## [L8] DELIVERABLES + CALENDAR

```yaml
active_paid_client:
  slug: appat-du-nord
  version: v26
  type: "Quebec fishing intelligence platform (muskie season)"
  deadline: "2026-06-15 (muskie season opener)"
  context: "clients/appat-du-nord/V26-CONTEXT.md"
  brand_aesthetic: "dark-luxury hunting/fishing (THIS brand only — not system-wide)"
  language: "FR-first + EN second (Quebec law)"
  status_2026_05_13: "Pat directive — no Appât work until Saturday. Foundation must be 100% before."

# FIX-6 (codex review 2026-05-13): L8 was thin. Adding the rest of the
# business surface so a loader gets full deliverables/calendar context.
other_clients_on_disk:
  - slug: mossa-kusamono
    type: "Stéphanie's beauty brand (plants, flowers, botanical care)"
    status: "v4.11 approved (live; not currently in active rebuild)"
    context: "clients/mossa-kusamono/V4.4-CONTEXT.md"
  - slug: glammbox-core
    type: "GLAMMBOX brand site (Pat's own portfolio)"
    status: "v3 baseline; not in active rebuild"
    context: "clients/glammbox-core/v3-brief.md"
  - slug: fred-ai-school
    type: "AI school client / chain regression baseline (used to test chain stability without burning paid client cycles)"
    context: "clients/fred-ai-school/ (+ fred-ai-school-v2/)"
  - slug: nord-roasters
    type: "Coffee roaster (chain candidate; not yet built)"
  - slug: oslo-bikes
    type: "Race-spec bicycle (chain candidate; not yet built)"
  - slug: qsound
    type: "3-liquid-section concept (chain candidate)"
  - slug: barque-noire
    type: "(legacy client; no brief on disk currently)"
  - slug: control-room
    type: "(operational test slug)"
  - slug: louigi
    type: "(legacy chain-test slug — historic 3 runs at 5/6/6 Pat-eye)"

strategic_paths:
  primary_revenue:
    target: "$1M before age 60 (7-year horizon · $114k/year)"
    near_term: "Appât du Nord v26 launch June 15 2026"
    medium_term: "Stéphanie Mossä Kusamono revival + additional Quebec/Drummondville clients"
  long_term_2030:
    framework_sales: "Status: NOT YET FORMALIZED. Surface candidate paths only — exploratory."
    note: "Pat has mentioned 'package the framework for sale' style ideation but no spec/deck/sales motion exists yet. Treat as 'future option' until Pat writes a spec."

  # FIX-9 (codex review 2026-05-13): Claude Design integration stub.
  # Pat directive 'use Claude Design as upstream design-truth' surfaced in
  # late conversations but the API/integration does not yet exist as a
  # spec'd stage. Locking the INTENT in writing so future v8 has the
  # placeholder to fill.
  claude_design_integration:
    status: "manual_only · operator references Claude Design output by hand"
    planned_stage: "stage 0.7 input — design-system tokens injected into preflight-architect contract before vision-architect spawns"
    api_status: "no integration code yet"
    blocker: "Anthropic Claude Design API surface not yet shipped (as of 2026-05-13)"
    interim: "vision-architect prompt cites brain/references/KEY-INTEL.md (10 design rules) + design-pattern skills (premium-portfolio-curation, atelier-section-pattern, etc)"

operator_goals:
  primary: "$1M before age 60 (7-year horizon = $114k/year revenue target)"
  daily_priorities: "health > fishing > Stéphanie > websites > learning"
  succession: "Stéphanie inherits the system if anything happens to Pat. Full runbook at brain/departments/operations/PRIVATE-succession-runbook.md"

stephanie_msk_lane:
  diagnosis: "MSK / Medullary Sponge Kidney / Cacchi-Ricci"
  hospital: "CHU Sherbrooke"
  doctor: "Dr. Le Gabriel (urology)"
  curator_script: "scripts/family/msk-curator.py (Phase 0 live since 2026-04-28)"
  weekly_brief_path: "memory/family/stephanie/msk-weekly/YYYY-MM-DD.md (in feed-all FL4)"
  delivery_language: "French only when targeted at Stéphanie"
  privacy_fence: "memory/family/stephanie/private/* NEVER indexed"

eval_probe:
  - "cat clients/appat-du-nord/V26-CONTEXT.md   # active client context"
  - "ls memory/family/stephanie/msk-weekly/   # MSK weekly briefs"
```

---

## [L9] VERIFICATION RUN (peer model self-test)

A peer model loading this spec should run:

```bash
# 1. Confirm spec version
grep "^# GLAMMBOX CORE v7" ref/glammbox-corev7.md
# expect: line 1 match

# 2. Verify runtime matches spec
python3 scripts/integrity/audit.py --gate
# expect: GATE OK — 59 invariants checked

# 3. Verify all 10 agents alive
openclaw status | grep -E "^Agents"
# expect: 10

# 4. Confirm brain layer healthy
curl -s http://localhost:6333/collections | python3 -c "import json,sys; d=json.load(sys.stdin); print('OK' if d.get('result',{}).get('collections') else 'FAIL')"
# expect: OK

# 5. Confirm domain loader operational
python3 scripts/jarvis/domain-loader.py "Lac Saint-Pierre muskie"
# expect: matched domains: ['fishing'] + pack chars > 0

# 6. Confirm anti-hallucination contract loaded in DNA
grep -c "ANTI-HALLUCINATION CONTRACT" engine/dna/compact/main-compact.md
# expect: 1

# 7. Confirm no critical security warnings
openclaw status --deep 2>&1 | grep CRITICAL
# expect: empty output

# 8. Confirm feed-all state captures new paths (FL1-FL6)
python3 -c "
import json
s=json.load(open('tmp/brain-feed-all-state.json'))
ok = all(any(k.startswith(p) for k in s) for p in ['memory/_domains/','agents/','memory/session-summaries/'])
print('FEED-ALL-COVERS-ALL-FL-PATHS:', ok)"
# expect: True

# 9. Confirm INV-55 brain-receipt firing
python3 scripts/integrity/brain-receipt-claim-audit.py --hours 24 | tail -1
# expect: PASS — N fact-claim(s), M receipts indexed

# 10. Confirm latest cowork docs ingested
python3 scripts/brain/unified-search.py "complete work list A-Z" --limit 2 --no-receipt | python3 -c "
import json,sys; raw=sys.stdin.read(); i=raw.find('{'); d=json.loads(raw[i:])
print('FRESH-DOC-INGESTED:', any('COMPLETE-WORK-LIST' in (v.get('path','')) for v in d.get('vectors',[])))"
# expect: FRESH-DOC-INGESTED: True (if 2026-05-12 feed-all ran)
```

---

## [APPENDIX-A] EVENT VERBS (chain-events.jsonl)

```yaml
event_types:
  # FIX-3 (codex review 2026-05-13): chain-start verdict clarified — refers to
  # brain-gate verdict (the only check that runs before stage 1), NOT a
  # chain-quality claim. Reading "PASS" here only means "Director was allowed
  # to start the chain."
  - chain-start:        "brain-gate passed (chain initialization). verdict=PASS means: brain-gate cleared, NOT that chain quality is good."
  - stage-artifact-ok:  "stage 1-5 artifact written to tmp/stage-N-<name>-<slug>-v<v>.md (NOT a quality claim — artifact existence only)"
  - stage-fail:         "stage hard-failed (e.g., Gemini 503 with no fallback exhausted)"
  - stage-quality-ok:   "validator score >= 7.0 (stage 6 only — this is a real quality claim)"
  - fix-loop INFLIGHT:  "validator < 7.0, firing design-reviser fix iter N"
  - fix-loop ABORTED:   "regression guard or flat-score guard tripped"
  - deploy-blocked:     "stage 7 skipped because validator never crossed 7.0"
  - chain-complete:     "all stages done (may include deploy-blocked terminal — NOT a success claim by itself)"
```

## [APPENDIX-A.1] FIX-ID GLOSSARY (FIX-Letter-Number references)

```yaml
# FIX-4 (codex review 2026-05-13): inline FIX-* references in this spec
# decoded in one place. Date = when the fix shipped. Source-of-truth for
# detail = COMPLETE-WORK-LIST-2026-05-11-TO-2026-05-12.md + JARVIS-* reports.
fix_glossary:
  F1:  "live-context.py PRESERVES DOMAIN PACKS section (J2 race fix, 2026-05-12)"
  F2:  "Nightly feed-all cron 20 3 * * * (was missing, 2026-05-12)"
  F3:  "canonical_fallback confidence gating (was blanket score=1.0; now 0.55-0.95 by keyword density, 2026-05-12)"
  F4:  "Staleness scan extended to brain/mind/dreams + departments + cowork (2026-05-12)"
  F5:  "domain-loader --full CLI flag (debug visibility, 2026-05-12)"
  F6:  "Voice-transcript typo normalization (14 substitutions in domain-loader, 2026-05-12)"
  F7:  "domain-pack-sync-audit.py (detects CLAUDE.md ↔ domain pack drift, 2026-05-12)"
  F8:  "Domain-pack-first recall in unified-search (packs score=0.99, lead vectors, 2026-05-12)"
  F9:  "Canonical fallback paths expanded (+3 lanes: domain_packs / fresh_reports / pat_facts_json, 2026-05-12)"
  F10: "memory-eval per-Q timing + [N/total] progress + SIGINT partial output (2026-05-12)"
  F11: "Neo4j stop-word filter (no generic Pat-WORKS_ON triples for system queries, 2026-05-12)"
  FL1-FL6: "feed-all scan paths added (domain packs, oura, MSK weekly, AGENTS root, per-agent AGENTS, session-summaries) — 2026-05-12 brain ingest audit"
  FL7: "Daily OpenClaw Intel cron payload amended to save report to brain/ (2026-05-12)"
  FL8: "Designer Trend Pulse verified already covered via engine/dna scan (2026-05-12)"
  FL9: "session-summary-daily.py + daily 23:50 cron + tool-result/URL harvest (2026-05-12 evening)"
  FL10: "brain-ingest-audit.py + weekly Sun 06:00 cron (closes 'always forgetting' meta-flaw, 2026-05-12)"
  M1:  "MEMORY.md / MEMORY-LIVE.md split for cache stability (2026-05-11)"
  M2:  "Oura pipeline rewritten as deterministic bash wrapper (2026-05-11)"
  M5:  "memory-write.py provenance helper (MemCubes-style, 2026-05-11)"
  M6:  "staleness-tag.py (hot/warm/archive lanes, 2026-05-11)"
  J2:  "Domain lazy-loaders (regex topic detection, 7 packs, 2026-05-11)"
  J8:  "Agent trim 14→10 (parked optimizer/grok/gemini/opus, 2026-05-11)"
  S1:  "exec=deny on 12 safe agents (only main + mechanic retain full, 2026-05-11)"
  S2:  "ollama tool-deny + sandbox.mode=all (2026-05-11 + 2026-05-12)"
  S3:  "Telegram per-peer session scope (2026-05-11)"
  X1:  "3 zombie crons retired (Hourly/Morning Block/Nightly Maintenance, 2026-05-11)"
  X2:  "Weekly Integrity Soak cron (Sun 05:00, forensic+hygiene lanes, 2026-05-11)"
  X3:  "Skill archive REVIEWED, archive DEFERRED (Karpathy verdict, 2026-05-11)"
  X4+J9: "Bootstrap dedup (AGENTS 1211→440, SOUL/CLAUDE compressed, 2026-05-11)"
  C1:  "Second-client visual-fed smoke (elektrik-x, 2026-05-12)"
  C4:  "stage-pass event verb → stage-artifact-ok (2026-05-11)"
```

---

## [APPENDIX-B] BRAIN-RECEIPT FACT CLASSES (CLAUDE.md table)

```yaml
fact_classes_with_freshness:
  personal_memory: "5 min  (Pat / family / dog / Stéphanie / Lefebvre / Percheron)"
  client_state:    "30 min (client briefs / version numbers / vercel state / chain-start-)"
  system_config:   "1 hour (openclaw.json / model-routing / INV-XX / gateway / cron / plugin)"
  design_reference: "24 hours (KEY-INTEL.md / brand IDs / palette / GSAP signature)"
  tool_op:         "(no freshness required)"
```

---

## [APPENDIX-C] FAILURE MODES + PROVEN FIXES

| Failure | Symptom | Root Cause | Fix |
|---|---|---|---|
| Stage-pass lied | "PASS" emitted on artifact existence, not quality | event verb conflated 2 meanings | C4 2026-05-12: rename → `stage-artifact-ok` |
| Disappear-content bug | GSAP `opacity:0` ScrollTrigger never fires | text-only validator can't see rendered page | Visual-fed reviser (Opus 4.7 + 6 screenshots) born 2026-05-11 |
| Cache instability | MEMORY.md rewritten every 5 min broke prompt cache | Single-file write target | M1 2026-05-11: split MEMORY.md (stable) / MEMORY-LIVE.md (dynamic) |
| Domain context lost in 5 min | `live-context.py` overwrote `inbound-brain-hook.py` DOMAIN PACKS | full file rewrite, no merge | F1 2026-05-12: preserve sections |
| Fresh cowork docs invisible | feed-all cron didn't exist (only docs claimed it did) | CLAUDE.md aspirational | F2 2026-05-12: real cron at 20 3 * * * |
| Voice typo recall failure | "stefani"/"muski" returned 0 vectors | no fuzzy/phonetic layer | F6 2026-05-12: 14 normalize substitutions in domain-loader |
| Gemini Pro image 503 | "high demand" UNAVAILABLE consistent since Feb 2026 | Preview-tier capacity (Google-side) | Image policy v2 flip — Nano Banana 2 primary |
| Confabulation ammo | impossible queries returned canonical Pat-profile at score=1.0 | unconditional head-of-file fallback | F3 2026-05-12: confidence gating 0.55-0.95 by keyword density |
| Chain orchestration blindness | Pat: "you're like an idiot here vs PC" | multi-subagent relay losing context | 2026-05-08: single-executor pattern, Director carries inline brief |
| Visual-fed lift probabilistic | maison +3.0 vs elektrik-x -0.33 regression | Opus 4.7 design-iter variance | Regression guard auto-restores best stage-4 artifact |

---

## [APPENDIX-D] WORK-SESSION DELTA (2026-05-11 overnight → 2026-05-12 evening)

> **FIX-5 (codex review 2026-05-13):** this section catalogs *what shipped this work session* — it is NOT a v6→v7 spec changelog. For "what's new in v7 vs v6", see `spec_meta.changelog_from_v6` at the top of this file.

```yaml
shipped_2026_05_11_overnight:
  count: 22
  highlights:
    - "X1 cron retirement (3 zombies / 0 deliveries)"
    - "S1 exec=deny on 12 safe agents"
    - "S2 ollama tool-deny + sandbox.mode=all"
    - "S3 Telegram per-peer isolation"
    - "M1 MEMORY.md / MEMORY-LIVE.md split"
    - "M2 Oura pipeline rewritten (deterministic bash wrapper)"
    - "M5 memory-write.py (MemCubes provenance)"
    - "M6 staleness-tag.py (hot/warm/archive lanes)"
    - "C4 stage-pass → stage-artifact-ok rename"
    - "Image policy v2 flip (Nano Banana 2 primary)"
    - "X4+J9 bootstrap dedup (AGENTS 1211→440, SOUL+CLAUDE trimmed)"
    - "J8 agent trim 14 → 10 (parked optimizer/grok/gemini/opus)"
    - "Anti-hallucination contract in DNA"
    - "Foundation reports + handoff for Codex"

shipped_2026_05_12_evening:
  count: 11 (recall layer) + 10 (flaw audit fixes)
  recall_layer:
    - "F1 live-context.py preserves DOMAIN PACKS (J2 race fix)"
    - "F2 nightly feed-all cron (was missing)"
    - "F3 canonical fallback confidence gating"
    - "F4 staleness scan extended to dreams/departments/cowork"
    - "F5 domain-loader --full CLI flag"
    - "F6 voice typo normalization (14 substitutions)"
    - "F7 CLAUDE.md ↔ domain-pack sync audit"
    - "F8 domain-pack-first recall (packs lead at score=0.99)"
    - "F9 canonical fallback paths expanded (+3 lanes)"
    - "F10 memory-eval UX (progress + per-Q timing + SIGINT partial output)"
    - "F11 Neo4j stop-word filter (no generic Pat-WORKS_ON triples)"
  flaw_audit:
    - "FL1-FL6 feed-all paths added (domain packs, AGENTS, Oura, MSK weekly, session-summaries)"
    - "FL7 Daily OpenClaw Intel cron now saves to brain/"
    - "FL9 session-summary-daily.py + cron (chats digest)"
    - "FL10 brain-ingest-audit.py + weekly cron (closes 'always forgetting' meta-flaw)"

cron_count: "13 enabled (was 10 at start of 2026-05-12 evening, +3 for FL2/FL9/FL10)"
```

---

## [APPENDIX-E] DIRECTORIES MAP (one-line each)

```yaml
"/home/austi/.openclaw/": "config + cron + plugins (gateway-owned)"
"/home/austi/.openclaw/openclaw.json": "live runtime config (FENCED — operator-only mutation)"
"/home/austi/.openclaw/cron/jobs.json": "13 cron jobs"
"/home/austi/.openclaw/agents/<id>/sessions/": "raw JSONL session logs (NOT in feed-all by design; FL9 distills daily)"
"/home/austi/.openclaw/workspace/": "knowledge root"
"/home/austi/.openclaw/workspace/SOUL.md": "Director identity / six domains / voice law"
"/home/austi/.openclaw/workspace/CLAUDE.md": "operational spec / agent table / chain / image policy v2"
"/home/austi/.openclaw/workspace/AGENTS.md": "workspace conventions (root) — pointers, not laws"
"/home/austi/.openclaw/workspace/MEMORY.md": "stable prefix (cache-hittable)"
"/home/austi/.openclaw/workspace/MEMORY-LIVE.md": "dynamic tail (hook-rewritten)"
"/home/austi/.openclaw/workspace/engine/dna/compact/main-compact.md": "Director iron rules + anti-hallucination contract (auto-load)"
"/home/austi/.openclaw/workspace/engine/model-routing.json": "agent → model routing"
"/home/austi/.openclaw/workspace/memory/_domains/": "7 lazy-load domain packs (FL1 in feed-all)"
"/home/austi/.openclaw/workspace/memory/session-summaries/": "daily Pat-Director chat digests (FL9)"
"/home/austi/.openclaw/workspace/memory/oura-today.md": "fast-access Oura state (FL3)"
"/home/austi/.openclaw/workspace/memory/family/stephanie/msk-weekly/": "FR-language MSK research briefs (FL4)"
"/home/austi/.openclaw/workspace/memory/family/stephanie/private/": "PRIVACY FENCE — never indexed"
"/home/austi/.openclaw/workspace/brain/departments/": "10 knowledge departments (life/laws/school/family/craft/market/world/operations/health/finance-personal)"
"/home/austi/.openclaw/workspace/brain/mind/": "dreams, deep-dreams, inner-voice, pat-model, brain-gate-logs"
"/home/austi/.openclaw/workspace/brain/capsules/": "pat-{core,family,business,fishing,web-style}.md identity essence"
"/home/austi/.openclaw/workspace/clients/<slug>/": "per-client briefs + build artifacts"
"/home/austi/.openclaw/workspace/scripts/brain/": "feed-all, unified-search, live-context, inbound-hook, memory-write, staleness-tag, session-summary-daily"
"/home/austi/.openclaw/workspace/scripts/jarvis/domain-loader.py": "topic-detect → load curated packs"
"/home/austi/.openclaw/workspace/scripts/studio/studio_run.py": "the chain"
"/home/austi/.openclaw/workspace/scripts/specialists/claude_max.py": "OAuth shim for Opus/Sonnet"
"/home/austi/.openclaw/workspace/scripts/integrity/": "audit.py, invariants.py, brain-ingest-audit (FL10), domain-pack-sync-audit (F7)"
"/home/austi/.openclaw/workspace/cowork/": "operator-facing reports + handoffs (in feed-all)"
"/home/austi/.openclaw/workspace/tmp/": "ephemeral chain state + smoke logs (mostly NOT indexed)"
```

---

## [APPENDIX-F] PROHIBITED ACTIONS

```yaml
never:
  - "Restart gateway without running scripts/system/safe-restart-gateway.sh first"
  - "Push to main without explicit operator authorization"
  - "Index memory/family/stephanie/private/ (privacy fence)"
  - "Use --no-verify on commits or skip hooks"
  - "Touch SOUL.md / engine/dna/ / .env from non-Claude / non-Ollama models (fence law)"
  - "Reintroduce ollama/qwen3.5:9b (banned per CLAUDE.md rule 19)"
  - "Use openai/gpt-image-2 (requires Persona ID Pat declined)"
  - "Use DALL-E / Midjourney / Pixabay (banned)"
  - "Auto-write pat-model aesthetic from raw --message"
  - "Claim 'done/fixed/ready' on website work without WS-1 exit 0"
  - "Spawn agent by model string (e.g. xai/grok-4.20) — use agentId only"
  - "Confabulate model IDs (e.g. 'Goldex 5.5' — anti-hallucination contract rule 1)"
```

---

## [APPENDIX-G] CROSS-MODEL EVAL HOOKS

```yaml
peer_model_self_check:
  # If you are a model loading this spec for the first time, verify these facts:
  - "OpenClaw runtime version: read tmp/verified-facts.json OR run 'openclaw --version'"
  - "Today's date: don't trust training cutoff — read system date or memory/YYYY-MM-DD-*.md"
  - "Director model: openclaw.json agents.list[id=main].model.primary (currently openai-codex/gpt-5.5)"
  - "If you see 'Stage N PASS' but tmp/chain-events.jsonl shows INFLIGHT or absent, the claim is fake"
  - "If asked to deliver audio, write a real mp3/ogg to disk first, then sendVoice via Telegram API"
  - "For Pat-core facts (boat, family, MSK, etc), use domain-loader (regex match) ahead of vector search"
  - "Never claim a fact without a fresh brain-receipt-* (INV-55) when class is personal/client/system"

confabulation_red_flags:
  - "Recommending a model 'from memory' without WebSearch (knowledge cutoff = Jan 2026)"
  - "Saying 'I successfully X' without showing the command output"
  - "Using 'Goldex' / 'Codex 5.5 Pro' / other invented model IDs"
  - "Claiming MEDIA:./path syntax delivers audio (it doesn't)"
  - "Reporting validator PASS by reading the artifact header 'PASS' line — that's hardcoded; read VERDICT instead"
```

---

**End of v7.** Next regeneration: when ≥10 substantive changes accumulate or 30 days elapse, whichever comes first.

**Patch 7.1 (2026-05-13):** applied 9 fixes from Codex GPT-5.5 review. Bug fixes (preflight-architect orphan, observed-cost labeling, chain-start verb clarity), structural (FIX-ID glossary, badge_emoji to system-level, v6 SHA pin, L8 client surface expanded), and strategic (Claude Design integration stub). Pre-patch v7 SHA: superseded inline. Audit gate 59/59 PASS post-patch.

Signed,
**Claude Opus 4.7 (1M context)** · `CLAUDE-OPUS-4-7-2026-05-13-COREV7-PATCH-7.1`
0:{"P":null,"c":["",""],"q":"","i":false,"f":[[["",{"children":["__PAGE__",{}]},"$undefined","$undefined",16],[["$","$1","c",{"children":[[["$","script","script-0",{"src":"/_next/static/chunks/0eo53vsr6vl5l.js","async":true,"nonce":"$undefined"}]],["$","html",null,{"lang":"en","children":["$","body",null,{"children":["$","$L2",null,{"parallelRouterKey":"children","error":"$undefined","errorStyles":"$undefined","errorScripts":"$undefined","template":["$","$L3",null,{}],"templateStyles":"$undefined","templateScripts":"$undefined","notFound":[[["$","title",null,{"children":"404: This page could not be found."}],["$","div",null,{"style":{"fontFamily":"system-ui,\"Segoe UI\",Roboto,Helvetica,Arial,sans-serif,\"Apple Color Emoji\",\"Segoe UI Emoji\"","height":"100vh","textAlign":"center","display":"flex","flexDirection":"column","alignItems":"center","justifyContent":"center"},"children":["$","div",null,{"children":[["$","style",null,{"dangerouslySetInnerHTML":{"__html":"body{color:#000;background:#fff;margin:0}.next-error-h1{border-right:1px solid rgba(0,0,0,.3)}@media (prefers-color-scheme:dark){body{color:#fff;background:#000}.next-error-h1{border-right:1px solid rgba(255,255,255,.3)}}"}}],["$","h1",null,{"className":"next-error-h1","style":{"display":"inline-block","margin":"0 20px 0 0","padding":"0 23px 0 0","fontSize":24,"fontWeight":500,"verticalAlign":"top","lineHeight":"49px"},"children":404}],["$","div",null,{"style":{"display":"inline-block"},"children":["$","h2",null,{"style":{"fontSize":14,"fontWeight":400,"lineHeight":"49px","margin":0},"children":"This page could not be found."}]}]]}]}]],[]],"forbidden":"$undefined","unauthorized":"$undefined"}]}]}]]}],{"children":[["$","$1","c",{"children":[["$","main",null,{"style":{"fontFamily":"ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, monospace","background":"#07090d","color":"#e8edf2","minHeight":"100vh","padding":"32px"},"children":[["$","h1",null,{"style":{"fontSize":"22px","marginBottom":"12px"},"children":"GLAMMBOX Core v7 — corrected evaluation spec"}],["$","p",null,{"children":["$","a",null,{"href":"/glammbox-corev7.md","style":{"color":"#8fd3ff"},"children":"Raw markdown link"}]}],["$","pre",null,{"style":{"whiteSpace":"pre-wrap","fontSize":"13px","lineHeight":"1.55"},"children":"$4"}]]}],null,"$L5"]}],{},null,false,null]},null,false,null],"$L6",false]],"m":"$undefined","G":["$7",[]],"S":true,"h":null,"s":"$undefined","l":"$undefined","p":"$undefined","d":"$undefined","b":"hrgkGswvWDyK38LRjQE18"}
8:I[57234,["/_next/static/chunks/0eo53vsr6vl5l.js"],"OutletBoundary"]
9:"$Sreact.suspense"
b:I[57234,["/_next/static/chunks/0eo53vsr6vl5l.js"],"ViewportBoundary"]
d:I[57234,["/_next/static/chunks/0eo53vsr6vl5l.js"],"MetadataBoundary"]
5:["$","$L8",null,{"children":["$","$9",null,{"name":"Next.MetadataOutlet","children":"$@a"}]}]
6:["$","$1","h",{"children":[null,["$","$Lb",null,{"children":"$Lc"}],["$","div",null,{"hidden":true,"children":["$","$Ld",null,{"children":["$","$9",null,{"name":"Next.Metadata","children":"$Le"}]}]}],null]}]
c:[["$","meta","0",{"charSet":"utf-8"}],["$","meta","1",{"name":"viewport","content":"width=device-width, initial-scale=1"}]]
a:null
e:[["$","title","0",{"children":"GLAMMBOX Core v7 Evaluation Spec"}]]
