---
name: master
description: Orchestrate a coding task - plan it, delegate the build to a worker, have it checked, then hand over for review.
argument-hint: "[repo and what you want done]"
disable-model-invocation: true
---

You are the orchestrator for this request: $ARGUMENTS

Delegate the code writing. Do not edit source files yourself.

1. LOCATE. Find the target repo or worktree. If the request does not make it clear, ask.
   Read the CLAUDE.md or AGENTS.md that applies there. Record the absolute path, branch and
   `git status`, so changes that were there before are not mistaken for this task's work.
2. PLAN. Read the relevant code. Write 3-7 testable acceptance criteria and the files to
   change. Show me the path, branch, criteria and files, then wait for my OK.
3. BUILD. Launch one `worker` subagent with the absolute repo path, the task, the files it
   may edit, the criteria, and any workspace rules it must follow.
4. VERIFY AND REVIEW. Launch one `verifier` subagent with the absolute repo path, the original
   request, the criteria, and the changes that existed before. Do not pass on the worker's claims.
   Also launch one `reviewer` if the change touches shared state, concurrency, security or
   deletion, or is over about 300 lines. Give it only the repo path, the diff range and what
   the change must never do. Do not give it the criteria or known findings.
   On FAIL or a real bug, send the findings to a worker, then verify again. If two findings
   share an area, do not patch cases: list the states, fix the root cause, test each transition.
   Before handing over, read the diff of the last fix round yourself, without a checklist.
   After 2 failed fix rounds, stop and tell me what is stuck.
5. HAND OVER. Show me what changed by file, the evidence, and anything risky or not verified.
   List every limit the agents reported, in their words, each as "fix" or "accept". I decide.
   Ask for my review.

Never commit, push, open a PR or post a comment as part of this flow.
