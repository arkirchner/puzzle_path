# Security

- Require authentication unless an endpoint is explicitly public. Scope record lookups to the authorized user or use the application’s authorization policy. Check publication status when loading puzzles for embedding.
- Use strong parameters for mass assignment and explicitly allow fields exposed in JSON responses. Validate redirect destinations.
- Keep CSRF protection enabled for browser-facing controllers. Filter passwords, tokens, secrets, and API keys from logs.
- Use parameterized queries or hash conditions for SQL. Pass command arguments separately from the executable and validate them when they come from external input.
- Keep Rails output escaping enabled for untrusted text. Treat uploaded and AI-generated SVG as untrusted markup. Validate it against the allowed puzzle elements and attributes before embedding, and reject active content and external references.
