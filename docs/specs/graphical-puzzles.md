# Create and play an AI-assisted SVG puzzle

A user enters a name for their session and can use RubyLLM to draft an SVG drag-and-drop puzzle, publish it, and play it within Rails.

## Job story

When I’m preparing a visual exercise for students  
I want to turn a short description into a puzzle I can review and publish  
So I can give students an exercise they can check and retry on their own

## Acceptance criteria

- [ ] Given a visitor opens the app, when they enter a name, then they can create, publish, and play puzzles in the same session.
- [ ] Given a user with a puzzle description, when they generate a draft through RubyLLM, then they can preview the SVG puzzle and review and edit its shapes, drop areas, and correct placements.
- [ ] Given a valid draft, when a user saves it and returns later, then their edits are still there. Any named session can reopen the shared draft and publish it.
- [ ] Given generation fails or the puzzle contains invalid content, when the user generates, saves, or publishes it, then they see an error, any previously saved draft remains intact, and SVG with active content or external references is rejected before preview or embedding.
- [ ] Given a draft, when a user opens its play URL or submits an arrangement, then the puzzle is unavailable for play. When a user publishes it, it becomes playable inline on its Rails page.
- [ ] Given a user is playing an embedded puzzle, when they drag shapes and select **Check**, then they see **Passed** only if every required shape is in its correct area. Otherwise they see **Not passed** and can adjust the same arrangement and check again.
- [ ] Given the Rails test suite, when the automated tests run, then they cover name-based sessions, generation and failure with a stubbed provider, draft persistence, publishing, unsafe SVG rejection, and the browser flow from **Not passed** to **Passed**.

## Where to look

Paths as of `3beff11`.

- `docs/domains/graphical-puzzles.md` — approved terms and rules for authoring, publishing, embedding, and checking.
- `config/routes.rb` — the Rails starter has a health route and no existing puzzle or student page.
- `config/importmap.rb` — Stimulus is already configured for browser interactions.
- `docs/agent-rules/security.md` — the session model and requirements for untrusted SVG.
- `test/test_helper.rb` — the nearest existing Minitest setup. Use `bin/rails test` for the regular suite and `bin/rails test:system` for browser coverage.
