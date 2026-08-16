# 验收标准对照表

## 已完成

- 以 MoonBit 作为主要实现语言：核心代码位于 `model.mbt`、`text.mbt`、
  `engine.mbt`、`profiles.mbt`、`report.mbt`。
- 提供清晰、完整的 README：见 `README.md`。
- 说明项目用途、主要功能及使用方法：见 `README.md` 和 `APPLICATION_ZH.md`。
- 提供可以实际运行的示例：执行 `moon run cmd/main`。
- 配置持续集成：见 `.github/workflows/ci.yml`。
- 提供可运行的测试：执行 `moon test`，当前 11 个测试全部通过。
- 项目能够正常构建：执行 `moon build` 已通过。
- 开发过程和提交记录可以追踪：仓库已有多次聚焦提交。
- 项目具有明确的功能边界和后续维护价值：见 `docs/DESIGN.md`、
  `docs/ROADMAP.md` 和 `APPLICATION_ZH.md`。
- 第三方代码、素材和依赖符合开源许可证要求：见 `LICENSE` 和
  `THIRD_PARTY.md`。
- 测试记录、更新日志、版本发布记录和设计说明已保留：见 `docs/TEST_RECORD.md`、
  `CHANGELOG.md`、`docs/RELEASE_RECORD.md` 和 `docs/DECISIONS.md`。

## 需要账号所有者完成

- 在 GitHub 上创建公开仓库：`https://github.com/WB-ai-nb/constraint-lens`。
- 用 GitHub Desktop 或命令行把本地仓库推送到 GitHub。
- 执行 `moon login` 登录 Mooncakes。
- 执行 `moon publish --dry-run` 完成发布预检。
- 执行 `moon publish` 发布到 mooncakes.io。
- 发布后检查 Mooncakes 页面和 manifest 是否可访问。
