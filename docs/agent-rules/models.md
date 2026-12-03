# Models and domain objects

- Put domain behavior in Active Record models or plain Ruby objects under `app/models/`. Use namespaces to group related concepts. Avoid a separate `app/services/` layer.
- Name objects after domain concepts and methods after the operation they perform. Use names such as `GraphicalPuzzle#publish` and `PuzzleAttempt#check` when they fit the design. Avoid generic suffixes such as `Service`, `Manager`, and `Handler` and entry points such as `.call` on domain objects.
- Use `ActiveModel::Model` when a plain Ruby object needs Rails validations or form integration.
- Reserve callbacks for data integrity work such as normalizing fields or setting defaults. Put email, payments, and external calls behind explicit operations.
- Prefer composition and extract focused domain objects when a model owns several concepts. Watch for objects that mostly use another object’s data, long parameter lists, conditionals on type, and mixins that hide dependencies.
