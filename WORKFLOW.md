\# AI Development Workflow



\## Feature



For this exercise, I built a Profile Settings Form in Flutter and implemented the feature twice from the same starting project. The purpose was to compare a deliberately vague AI-assisted workflow with a structured workflow that included repository exploration, planning, implementation constraints, testing, and verification.



\## Round 1 — Vague Prompt



For Round 1, I intentionally used a minimal prompt asking the AI to build a profile settings form in the Flutter project. The AI was given little implementation guidance and was allowed to decide how to structure the feature.



The Round 1 implementation included `lib/pages/profile\_settings\_page.dart` and was committed to the `ai-workflow-round-1` branch. The implementation was then reviewed manually to identify issues and differences that could be compared with the second approach.



\## Round 2 — Structured Workflow



For Round 2, I started from the clean `main` branch and used a fresh AI session. Instead of immediately asking the AI to code, I asked it to inspect the repository, identify relevant files and existing patterns, and create an implementation plan. The implementation prompt then provided explicit requirements, constraints, accessibility expectations, testing requirements, and verification steps.



The Round 2 implementation changed the structure of the feature. The previous `lib/pages/profile\_settings\_page.dart` implementation was removed and replaced with `lib/profile\_form.dart`. Round 2 also added `test/profile\_form\_test.dart` and modified `test/widget\_test.dart`.



\## Comparison



The Git diff between the branches shows 12 changed files, with 350 insertions and 331 deletions. The most significant implementation difference was the restructuring of the profile form. Round 1 used `lib/pages/profile\_settings\_page.dart`, while Round 2 introduced `lib/profile\_form.dart`.



Testing was also a clear difference. Round 2 added `test/profile\_form\_test.dart` with 86 lines and modified `test/widget\_test.dart`. This made the profile form explicitly testable and added dedicated coverage that was not present in the same form in Round 1.



The AI workflow artifacts also differed. The diff shows changes to the implementation plan, task, and walkthrough artifacts between the two rounds. `Claude.md` was also changed, reflecting project rules learned during the exercise.



\## Correctness, Accessibility, and Edge Cases



The structured Round 2 prompt explicitly required validation, accessible form controls, error handling, loading behavior, and edge-case testing. This gave the AI clearer criteria to implement and verify than the vague Round 1 prompt.



The Git diff provides concrete evidence of the structural and testing differences between the branches. The additional profile form test file in Round 2 also made it easier to verify the intended behavior rather than relying only on visual inspection.



\## Review Effort



Round 1 required less planning before implementation because the prompt was intentionally vague. Round 2 required additional planning and specification before coding, but this made the implementation and verification process more deliberate. The important lesson was that time spent giving the AI precise requirements can reduce uncertainty during review and make the resulting work easier to verify.



\## AI Mistake



During the review process, I did not assume that the AI-generated implementation was automatically correct. I manually tested and reviewed the generated code and used the Git diff to identify differences between the two approaches. Any issues discovered during this review were corrected before considering the Round 2 implementation complete.



\## Conclusion



This exercise demonstrated that effective AI-assisted development requires more than asking an AI tool to write code. The Round 2 workflow used repository exploration, planning, explicit requirements, constraints, testing, and verification. Comparing the two branches with Git made the differences visible in the actual project files and showed the value of directing and reviewing AI rather than simply accepting its output.



