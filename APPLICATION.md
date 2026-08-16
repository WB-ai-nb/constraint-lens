# Constraint Lens Project Application

## Basic Information

- Project name: Constraint Lens
- Participant: 武步
- Contact email: wubu1234@qq.com
- Contact phone: 19733880451
- GitHub repository: https://github.com/WB-ai-nb/constraint-lens
- Mooncakes owner: WB-ai-nb
- Mooncakes package: constraint-lens
- Project direction: MoonBit native developer tooling library
- Ported project: No, this is an original MoonBit implementation.
- Open source license: MIT

## Project Summary

Constraint Lens is a MoonBit rule engine for explainable audits of project
documentation and release text. It helps maintainers check whether README files,
release notes, and application briefs contain the information reviewers need:
purpose, usage commands, test commands, CI notes, release flow, license status,
and clear scope.

The package contributes to the MoonBit ecosystem as reusable engineering
infrastructure. It can be embedded by MoonBit libraries, templates, and CI tools
that want deterministic text checks without relying on external services.

## Direction and Use Cases

The target users are MoonBit package authors, template maintainers, hackathon
participants, and release managers. Typical use cases include pre-review README
checks, release-note checks, project-application checks, and automated CI smoke
checks before publishing to mooncakes.io.

## Core Features

- Weighted rule engine with severity and score.
- Deterministic text matching with evidence line numbers.
- Built-in MoonBit package acceptance profile.
- Changelog/release-note and project-application profiles.
- Markdown and JSON-like report exporters.
- Runnable CLI-style example and focused unit tests.
- GitHub Actions workflow for check, build, test, and example execution.
- Mooncakes-ready metadata in `moon.mod`.

## Current Foundation and Plan

The repository contains MoonBit source code, a runnable example, tests, README,
MIT license, CI workflow, API notes, design notes, release process, test record,
changelog, issue templates, and third-party license notes.

The next maintenance steps are adding file-input adapters, optional custom rule
serialization, and a stricter Markdown heading parser while keeping the core
engine dependency-free.

## Originality and References

Constraint Lens is an original MoonBit implementation. It does not port a
third-party project and does not contain source code, assets, fixtures, or data
from unknown or closed sources.

## Submission Notes

The local repository is ready for public submission after pushing it to the
GitHub URL above and publishing `WB-ai-nb/constraint-lens` with `moon publish`.
If the real account owner differs, replace `WB-ai-nb` consistently before the
first public release.
