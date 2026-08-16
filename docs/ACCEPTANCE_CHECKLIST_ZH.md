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

## 已完成的账号侧步骤

- GitHub 远程仓库已配置为：`https://github.com/WB-ai-nb/constraint-lens`。
- 本地 `main` 分支已同步到 `origin/main`。
- 已执行 `moon login` 登录 Mooncakes。
- 已执行 `moon publish --dry-run`，服务器返回 dry-run 成功。
- 已执行 `moon publish`，服务器返回 `200 OK`。
- Mooncakes 文档页：
  `https://mooncakes.io/docs/WB-ai-nb/constraint-lens`。
- Mooncakes manifest：
  `https://mooncakes.io/api/v0/manifest/WB-ai-nb/constraint-lens`。
