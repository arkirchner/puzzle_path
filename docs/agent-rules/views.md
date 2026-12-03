# Views and presenters

- Render prepared data in templates. Move queries and business calculations to models and complex display decisions to presenters.
- Instantiate presenters in the controller when needed and pass data to partials explicitly as locals. Extract repeated markup into partials.
- Keep helpers focused on simple formatting such as dates and currencies. Prefer a presenter when a helper needs substantial display logic.
- Keep Stimulus controllers focused on browser interactions. Return HTTP 422 for invalid forms rendered through Turbo.
