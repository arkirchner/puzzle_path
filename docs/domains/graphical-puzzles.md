# Graphical puzzles

A user creates and publishes an SVG puzzle that can be embedded in the Rails app, where a user arranges shapes and checks whether they passed.

## Language

| Term | What it means here | Watch out |
| --- | --- | --- |
| User | A person who gives a name for their current browser session. | The same user can create and solve puzzles. |
| Graphical puzzle | An SVG graphic with shapes the user drags into areas. | The first version covers drag-and-drop puzzles. |
| AI support | AI does most of the creation work when the user chooses to use it. | The first slice starts with AI-assisted creation. |
| Save | Keep the puzzle as a shared draft. | Publish is a separate step. |
| Publish | Make a draft available to play. | Any named session can publish a draft. |
| Embed | Place a published puzzle in the Rails app so a user can work on it. | |
| Check | The user asks whether the current arrangement is correct. | The result applies to the whole arrangement. |
| Passed / Not passed | The two possible results of Check. | These are the complete results for the first version. |
| Puzzle attempt | A user’s current arrangement of shapes and the result of their latest check, if any. | Proposed term. The user can adjust and check again after a Not passed result. |

## Flow

1. **The user started a session.** The user gave the name shown during the session.
2. **The puzzle was created.** The user created it manually or used AI support. With AI support, the user could review and edit the generated puzzle.
3. **The puzzle was published.** A user made the saved draft available to play.
4. **The puzzle was embedded.** The published puzzle became available to users where it was placed in the Rails app.
5. **The user checked their arrangement.** They received Passed if every required shape was in its correct area, or Not passed otherwise.
6. **The user checked again, if needed.** After a Not passed result, they could adjust the shapes and use Check again.

## Rules

- Whenever a visitor enters a name, they can create, edit, publish, and play puzzles in that session.
- Whenever a user uses AI to create a puzzle, the user can review and edit the generated puzzle before publishing it.
- Whenever a user saves a puzzle, the shared draft is available for editing and still requires publishing before it can be played.
- Whenever a puzzle is embedded in the Rails app, it must already be published.
- Whenever the user uses Check, they receive Passed if every required shape is in its correct area and Not passed otherwise.
- Whenever the user receives Not passed, they can adjust the arrangement and check again.

## Aggregates

An aggregate owns a rule and can refuse an action that would break it.

### Graphical puzzle

- **Protects** the publication requirement for embedding.
- **Contains** the shapes, their correct areas, and the puzzle’s publication status.
- **Emits** The puzzle was created and The puzzle was published. The embedding event follows the rule that only published puzzles can be embedded.

### Puzzle attempt

- **Protects** the rule that a check yields Passed only when every required shape is in its correct area.
- **Contains** the user’s current placements and latest check result, with a reference to the published puzzle.
- **Emits** The user checked their arrangement and The user checked again.

## Contexts

One context, Graphical puzzles, covers the flow. A context is where terms keep a consistent meaning. The author defines the shapes and their correct areas, and those same definitions determine whether the player passes. A user can do both in one session.
