# Security

- The first slice uses a session display name for shared puzzle authoring and play. Every named session can edit and publish drafts. Check publication status when loading puzzles for embedding or checking an arrangement.
- Use strong parameters for mass assignment and explicitly allow fields exposed in JSON responses. Validate redirect destinations.
- Keep CSRF protection enabled for browser-facing controllers. Filter passwords, tokens, secrets, and API keys from logs.
- Use parameterized queries or hash conditions for SQL. Pass command arguments separately from the executable and validate them when they come from external input.
- Keep Rails output escaping enabled for untrusted text. Treat uploaded and AI-generated SVG as untrusted markup. Validate it against the allowed puzzle elements and attributes before embedding, and reject active content and external references.
