# AI Development Workflow

## Feature

For this exercise, I built a Profile Settings Form in Flutter and implemented the feature twice from the same starting project. The purpose was to compare a deliberately vague AI-assisted workflow with a structured workflow that included repository exploration, planning, implementation constraints, testing, and verification.

## Round 1 — Vague Prompt

For Round 1, I intentionally used a minimal prompt asking the AI to build a profile settings form in the Flutter project. The AI was given little implementation guidance and was allowed to decide how to structure the feature.

The Round 1 implementation included a `lib/pages/profile_settings_page.dart` file and placed the profile settings implementation there. The round was then reviewed and committed to the `ai-workflow-round-1` branch.

## Round 2 — Structured Workflow

For Round 2, I started from the clean `main` branch and used a fresh AI session. Instead of immediately asking the AI to code, I asked it to inspect the repository, identify relevant files and existing patterns, and create an implementation plan. The implementation prompt then provided explicit requirements, constraints, accessibility expectations, testing requirements, and verification steps.

The Round 2 implementation changed the structure of the feature. The previous `lib/pages/profile_settings_page.dart` implementation was removed and replaced with `lib/profile_form.dart`. Round 2 also added `test/profile_form_test.dart`, while `test/widget_test.dart` was modified. This made the testing of the profile form an explicit part of the implementation.

## Comparison

The Git diff between the branches shows 12 changed files, with 350 insertions and 331 deletions. The most significant implementation difference was the restructuring of the profile form. Round 1 contained `lib/pages/profile_settings_page.dart`, while Round 2 removed that file and introduced `lib/profile_form.dart`.

Testing was also a clear difference. Round 2 added `test/profile_form_test.dart` with 86 lines and modified the existing `test/widget_test.dart`. This provided dedicated test coverage for the profile form instead of relying only on the original project test structure.

The AI workflow artifacts also differed. Round 1 contained its own implementation plan, task, and walkthrough artifacts, while Round 2 generated updated versions of these artifacts with larger and more detailed content. The diff also shows changes to `Claude.md`, reflecting the project rules learned during the exercise.

## Review Effort

Round 1 required less direction before implementation because the initial prompt was intentionally vague. Round 2 required additional planning and review before coding, but the structured process provided clearer implementation decisions and explicit verification through tests and project checks.

The comparison demonstrates that a more deliberate AI workflow produces more traceable development decisions and makes testing and review part of the implementation rather than treating them as optional final steps.

## AI Mistake

During the review process, I treated the generated implementation as something that needed to be verified rather than assuming the AI output was automatically correct. The Git comparison showed that the AI made substantial structural changes between the two rounds, so reviewing the changed files and tests was necessary to confirm that the implementation still matched the intended feature.

## Conclusion

This exercise showed that effective AI-assisted development is not simply asking an AI tool to write code. The structured Round 2 workflow added repository exploration, planning, explicit requirements, constraints, testing, and verification. Comparing the two branches with Git made the differences visible in the actual project files and demonstrated why AI output still requires developer review.
