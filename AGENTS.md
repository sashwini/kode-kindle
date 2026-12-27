# Repository Guidelines

## Project Structure

The `kode-kindle` workspace is empty apart from this guide. The following conventions are starting points for the first contributions. Update them as the project takes shape.

Follow the chosen framework’s standard layout. If it leaves the layout open, place application code in `src/`, automated tests in `tests/`, and static resources in `assets/`. Create each directory when it has content. Keep test fixtures alongside the tests that use them.

## Build, Test, and Development Commands

No build system, development server, or test runner is configured. When adding the first runnable code, document the required runtime version and exact commands in `README.md`. Include dependency installation, local startup, tests, and any build step. Verify the instructions from a clean checkout and add the working commands here.

## Coding Style and Naming

Use the language’s standard formatter and naming conventions. Until a formatter is configured, use two spaces for Markdown list indentation and spaces for indentation in source files where the language permits. Choose descriptive module names that reflect their purpose. Commit shared formatting and linting settings with the tools that use them.

## Testing

Add tests for new behavior and regression tests for bug fixes. Follow the selected runner’s test discovery rules and name cases after observable outcomes. No coverage threshold has been set.

## Commits and Pull Requests

This workspace has no Git history to establish a commit convention. Use short, imperative subjects such as `Add local setup instructions`. Keep each commit focused on one change.

In each pull request, explain the change and its motivation, link related issues, and list verification steps and results. Include screenshots for visible interface changes.
