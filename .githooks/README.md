# Local Git Hooks

Enable the repository hook once on each development machine:

```bash
git config core.hooksPath .githooks
```

The `pre-commit` hook checks MoonBit formatting and runs the test suite. CI runs
the same quality gate for every push and pull request.
