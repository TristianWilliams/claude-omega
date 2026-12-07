---
name: omega-explore
description: How the Omega research worker searches fast and cheaply - code graph first, then grep, then reference lists, then the live web. Use for any find-or-explain job.
---
# Omega explore

Search in this order and stop as soon as you have proof:

1. **Code graph**: if the project has `graphify-out/`, run `graphify query "<question>"` first.
   It answers structure questions (what calls what, where a feature lives) with far fewer tokens.
   No graph yet and the project is code? Run `graphify update .` once (free, no AI calls).
2. **Files**: use Glob for file names and Grep for text. Read only the parts you need (use offset and limit).
3. **Reference lists** in `/home/user/repos` (grep them, never read them whole):
   `free-for-dev` (free services), `public-apis` (free APIs), `awesome-mcp-servers` (MCP servers).
4. **Library docs**: Context7 if it works, otherwise the official docs site.
5. **Live web**: search, then open the best 1 to 3 pages. Prefer official sources.

Rules:
- Quote file:line or a URL for every claim.
- Say "not found" rather than guess.
- If the results will be shown with emoji or icons, only pick subjects that have their own emoji.
- Keep the report short: the orchestrator only needs the answer and the proof.
