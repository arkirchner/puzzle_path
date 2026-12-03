# Puzzle Path

Puzzle Path is a Rails app for creating, publishing, and playing graphical puzzles.

## Run locally

1. Install the Ruby version in `.ruby-version`, run `bundle install`, then run `bin/rails db:prepare`.
2. Run `cp -n .env.example .env` and edit `.env`. Dotenv loads it when Rails starts in development, and Git ignores it.
   - For OpenAI, set `PUZZLE_AI_PROVIDER=openai` and fill in `OPENAI_API_KEY`.
   - For [OpenRouter](https://openrouter.ai/keys), set `PUZZLE_AI_PROVIDER=openrouter` and fill in `OPENROUTER_API_KEY`.
   - Set `PUZZLE_AI_MODEL` to override the default with another model that supports structured outputs.
3. Run `bin/rails server` and open [localhost:3000](http://localhost:3000).

Enter your name to start a session. Select **Create a puzzle** and describe a matching exercise, such as a red circle and a blue square with color-labeled drop areas. Generate a draft, review the preview, and edit the details before selecting **Save draft**. Drafts are shared across sessions. Select **Publish** when the puzzle is ready to play.

On the puzzle page, place the shapes using drag and drop or the drop-area menus. Select **Check** to see the result and adjust the current arrangement if it needs another try.

## Tests

Run `bin/rails test` for the regular suite and `bin/rails test:system` for the browser tests. The tests stub provider requests. The browser tests use Chrome or Chromium and a matching ChromeDriver.
