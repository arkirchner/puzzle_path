# Testing

- Use Rails’ built-in Minitest suite under `test/`. Run `bin/rails test` for the regular suite and `bin/rails test:system` for browser tests.
- Use red, green, refactor for changes to behavior. Start with a focused test and confirm it fails for the expected reason. Implement the behavior, get the test passing, then refactor with the test green.
- Test observable behavior through public interfaces. Cover changed public model and domain behavior and the relevant conditional outcomes. Keep setup, exercise, and assertions clear. Tear down resources when the framework does not handle it.
- Put most coverage in model and domain tests, use Rails integration tests for HTTP behavior, and reserve system tests for important browser interactions such as dragging shapes and checking a puzzle.
- Keep data specific to a test in its test body. Use shared `setup` for common prerequisites when it keeps the tests easy to read.
- Use Rails fixtures for shared persisted records and keep them small. Build records in memory when the test does not need persistence. Use built-in assertions to check outcomes such as validation errors and record changes.
- Stub external HTTP at the boundary. Use WebMock to block real requests if it is configured. Exercise the object under test through its public API.
