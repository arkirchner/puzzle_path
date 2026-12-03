# Graphical puzzles

An admin creates and publishes an SVG puzzle that can be embedded in the Rails app, where a student arranges shapes and checks whether they passed.

## Language

| Term | What it means here | Watch out |
| --- | --- | --- |
| Graphical puzzle | An SVG graphic with shapes the student drags into areas. | The first version covers drag-and-drop puzzles. |
| AI support | AI does most of the creation work when the admin chooses to use it. | The admin can also create the puzzle manually. |
| Save | Keep the puzzle as the admin’s work. | Publish is the separate approval step. |
| Publish | The admin approves the puzzle and makes it eligible to embed. | The same approval applies to puzzles created manually or with AI support. |
| Embed | Place a published puzzle in the Rails app so a student can work on it. | |
| Check | The student asks whether the current arrangement is correct. | The result applies to the whole arrangement. |
| Passed / Not passed | The two possible results of Check. | These are the complete results for the first version. |
| Puzzle attempt | A student’s current arrangement of shapes and the result of their latest check, if any. | Proposed term. The student can adjust and check again after a Not passed result. |

## Flow

1. **The puzzle was created.** The admin created it manually or used AI support. With AI support, the admin could review and edit the generated puzzle.
2. **The puzzle was published.** The admin approved it for embedding.
3. **The puzzle was embedded.** The published puzzle became available to students where it was placed in the Rails app.
4. **The student checked their arrangement.** They received Passed if every required shape was in its correct area, or Not passed otherwise.
5. **The student checked again, if needed.** After a Not passed result, they could adjust the shapes and use Check again.

## Rules

- Whenever the admin uses AI to create a puzzle, the admin can review and edit the generated puzzle before publishing it.
- Whenever the admin saves a puzzle, embedding still requires the admin’s publish approval.
- Whenever a puzzle is embedded in the Rails app, it must already be published.
- Whenever the student uses Check, they receive Passed if every required shape is in its correct area and Not passed otherwise.
- Whenever the student receives Not passed, they can adjust the arrangement and check again.

## Aggregates

An aggregate owns a rule and can refuse an action that would break it.

### Graphical puzzle

- **Protects** the admin’s approval requirement for embedding.
- **Contains** the shapes, their correct areas, and the puzzle’s publication status.
- **Emits** The puzzle was created and The puzzle was published. The embedding event follows the rule that only published puzzles can be embedded.

### Puzzle attempt

- **Protects** the rule that a check yields Passed only when every required shape is in its correct area.
- **Contains** the student’s current placements and latest check result, with a reference to the published puzzle.
- **Emits** The student checked their arrangement and The student checked again.

## Contexts

One context, Graphical puzzles, covers the flow. A context is where terms keep a consistent meaning. The admin defines the shapes and their correct areas, and those same definitions determine whether the student passes.
