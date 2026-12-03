# Views and presenters

- Use native HTML elements for their semantics, including landmarks, headings, links, buttons, and labeled form controls. Use [Beer CSS](https://www.beercss.com/) elements, helpers, and theme variables for styling. Keep custom CSS limited to behavior or presentation Beer CSS does not cover, such as SVG puzzle interactions.
- The shared Rails layout loads the local Beer CSS 5.0.3 stylesheet from `vendor/assets/stylesheets/beercss/`. Use native controls and the existing Stimulus setup for interactions.
- Render prepared data in templates. Move queries and business calculations to models and complex display decisions to presenters.
- Instantiate presenters in the controller when needed and pass data to partials explicitly as locals. Extract repeated markup into partials.
- Keep helpers focused on simple formatting such as dates and currencies. Prefer a presenter when a helper needs substantial display logic.
- Keep Stimulus controllers focused on browser interactions. Return HTTP 422 for invalid forms rendered through Turbo.
