# Puzzle Path

Puzzle Path is a planned Rails app where admins create and publish SVG drag-and-drop puzzles for students. An admin can create a puzzle manually or review and edit an AI-generated puzzle before publishing it. Saving keeps the admin’s work. Publishing approves it for embedding. A student can check their arrangement and receives Passed only when every required shape is in its correct area. After Not passed, the student can adjust the arrangement and check again.

Use the vocabulary and rules in [Graphical puzzles](docs/domains/graphical-puzzles.md) when working on puzzle behavior. Read it before changing creation, publication, embedding, or checking.

## Commands


| Task | Command |
| --- | --- |
| Start development processes | `bin/dev` |
| Run the Rails test suite | `bin/rails test` |
| Run a focused test | `bin/rails test test/path/to/file_test.rb:42` |
| Run lint or dependency checks | `bundle exec rubocop` or `bundle exec bundle-audit check` |
| Inspect routes or apply local migrations | `bin/rails routes` or `bin/rails db:migrate` |
| Run the project’s CI checks locally | `bin/ci` |

## Rails rules

Read and apply the relevant rules before changing Rails code. Use the affected behavior as well as file paths to select the rules. Read the testing rules for behavior changes and the security rules for changes to authorization, input, or rendered content.

| Area | Guidance |
| --- | --- |
| Models and domain objects | [Models](docs/agent-rules/models.md) |
| Routes and HTTP actions | [Controllers](docs/agent-rules/controllers.md) |
| Behavior changes and test code | [Testing](docs/agent-rules/testing.md) |
| Authorization, external input, and output safety | [Security](docs/agent-rules/security.md) |
| Templates, presenters, Turbo, and Stimulus | [Views](docs/agent-rules/views.md) |
| Queries, schema, and migrations | [Database](docs/agent-rules/database.md) |
| Code clarity and comments | [Comments](docs/agent-rules/comments.md) |
