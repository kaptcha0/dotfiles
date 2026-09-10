# AGENTS.md: OpenCode Session Guidelines

This file contains high-signal, repo-specific guidance to help agents avoid mistakes and ramp up quickly during OpenCode sessions.

## Investigation Strategy
1.  **Prioritize Sources:** Read `README*`, root manifests, workspace config, lockfiles first.
2.  **Configuration Focus:** Examine build, test, lint, formatter, typecheck, codegen configs, and CI workflows.
3.  **Executable Truth:** Prefer executing code or configuration over prose when conflicts arise.
4.  **Entrypoint Discovery:** If architecture is unclear, inspect representative code files to find package boundaries and execution flow.

## Extraction Focus
Extract only high-signal facts:
*   **Exact Commands:** Capture non-obvious developer commands.
*   **Execution Flow:** Document required command order (e.g., `lint -> typecheck -> test`).
*   **Boundaries:** Map monorepo/multi-package boundaries and major entrypoints.
*   **Quirks:** Note framework/toolchain specifics (codegen, build artifacts, environment loading, dev servers).
*   **Testing:** Record fixture requirements, prerequisites, and special test workflows.
*   **Constraints:** Preserve existing style/workflow conventions from instruction files.

## Question Policy
*   **Rule:** Only ask the user for information if the repo cannot answer something important.
*   **Focus Areas:** Undocumented team conventions, missing setup/test prerequisites.
*   **Avoid:** Asking about obvious information.

## Writing Rules
*   **Inclusion Criteria:** Only include guidance that is:
    *   Exact commands or shortcuts agents would guess wrong.
    *   Architecture notes not obvious from filenames.
    *   Conventions that deviate from language/framework defaults.
    *   Setup requirements or operational *gotchas*.
    *   References to existing, relevant instruction sources.
*   **Exclusions:** Omit generic advice, long tutorials, obvious language conventions, and speculative claims.
*   **Format:** Use short sections and bullet points. Keep the file minimal unless the repository complexity demands it.