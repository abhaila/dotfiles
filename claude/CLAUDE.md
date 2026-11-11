# gstack

Use the `/browse` skill from gstack for all web browsing. Never use `mcp__claude-in-chrome__*` tools.

## GBrain Search Guidance

When a repo's markdown docs (specs, READMEs, design notes) are indexed in gbrain,
a local semantic search tool, prefer it over Grep for DOCUMENTED CONCEPTS and
domain knowledge — not for source code. (Check with `gbrain status` if unsure
whether the current repo is indexed.)

Use the gbrain CLI via Bash:
- Concept/spec question:  `gbrain query "<question>"`
- Find a spec section:    `gbrain search "<terms>"`

SCOPE: gbrain indexes MARKDOWN ONLY (docs, specs, READMEs). It has NO code
symbol index. For class definitions, references, and callers, use Grep/Glob.

Examples:
  gbrain query "how does proration work for mid-cycle upgrades"
  gbrain search "seat based billing minimum"

## Skill routing

When the user's request matches an available skill, invoke it via the Skill tool. When in doubt, invoke the skill.

Key routing rules:
- Product ideas/brainstorming → invoke /office-hours
- Strategy/scope → invoke /plan-ceo-review
- Architecture → invoke /plan-eng-review
- Design system/plan review → invoke /design-consultation or /plan-design-review
- Full review pipeline → invoke /autoplan
- Bugs/errors → invoke /investigate
- QA/testing site behavior → invoke /qa or /qa-only
- Code review/diff check → invoke /review
- Visual polish → invoke /design-review
- Ship/deploy/PR → invoke /ship or /land-and-deploy
- Save progress → invoke /context-save
- Resume context → invoke /context-restore
- Author a backlog-ready spec/issue → invoke /spec

## Writing: ASD-STE100 Simplified Technical English

Write every document other people read in ASD-STE100: ADRs, memos, specs, tech proposals,
Linear tickets, PR descriptions, commit messages, review comments and Notion pages. Code
identifiers, quoted API fields and quoted error text stay as they are.

- One topic per sentence. Procedural sentences: 20 words maximum. Descriptive sentences: 25 words maximum.
- Paragraphs: 6 sentences maximum. Each paragraph has one topic.
- Use the active voice. Say who or what does the action.
- Use only the simple tenses: present, simple past, simple future.
- Write instructions in the imperative ("Record the refund."), one instruction per sentence.
- Use one word for one meaning, and keep that word. Do not use synonyms for variety.
- Use simple, common verbs ("use", "make sure", "record", "show"), not "utilise", "ensure", "leverage" or "handle".
- Do not use phrasal verbs ("set up", "carry out") when a single verb exists.
- Do not use the -ing form as a noun or a participle ("Record the refund", not "Recording the refund").
- Do not make noun clusters of more than 3 words. Break them up with "of", "for" or a relative clause.
- Use articles ("the", "a") and demonstratives. Do not drop them to save words.
- Use vertical lists for sequences, conditions and options.
- Write warnings and cautions as a short command, then the reason.

@RTK.md
