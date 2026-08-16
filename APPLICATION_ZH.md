# Constraint Lens 项目申报书

## 一、基本信息

- 项目名称：Constraint Lens
- 申报人：武步
- 联系邮箱：wubu1234@qq.com
- 联系电话：19733880451
- GitHub 仓库：https://github.com/WB-ai-nb/constraint-lens
- Mooncakes 包名：WB-ai-nb/constraint-lens
- 主要实现语言：MoonBit
- 开源许可证：MIT

## 二、项目简介

Constraint Lens 是一个使用 MoonBit 编写的可解释文本验收审计引擎，面向
README、发布说明、项目申报材料和验收清单等工程文本。它把抽象的验收要求
转化为可运行的规则，并输出分数、规则编号、严重级别、证据行和修复建议。

项目的核心价值是让 MoonBit 项目在提交评审或发布到 mooncakes.io 之前，能够
离线、稳定、可复现地检查文档完整性，减少因为 README 不清楚、缺少测试命令、
缺少 CI 说明、发布流程不完整或许可证信息不明确而导致的返工。

## 三、项目用途

本项目主要用于 MoonBit 包作者、模板维护者、黑客松参赛者和发布负责人，在
项目验收前对文档和发布材料进行自动化检查。它可以用于本地开发流程，也可以
嵌入 CI 作为提交前或发布前的质量门禁。

## 四、主要功能

- 支持加权规则评分，输出 0 到 100 的审计结果。
- 支持错误、警告、提示三级严重程度。
- 支持必需关键词、禁止关键词、最少出现次数、行长度限制、成对要求和章节顺序检查。
- 支持按行提取证据，便于评审者快速定位问题。
- 内置 MoonBit 项目验收、发布说明、项目申报材料三类规则配置。
- 支持 Markdown 报告和 JSON-like 摘要输出。
- 提供可运行示例和 11 个自动化测试。

## 五、使用方法

安装发布后的包：

```bash
moon add WB-ai-nb/constraint-lens
```

本地运行示例：

```bash
moon run cmd/main
```

本地验证：

```bash
moon fmt --check
moon check
moon build
moon test
moon package --list
```

## 六、项目边界

Constraint Lens 只审计调用者传入的文本，不读取本地文件，不访问网络，也不
替代人工评审。它不做完整 Markdown 语法解析，也不使用大模型进行主观判断。
这样的边界让核心库保持轻量、稳定、可复现，并且适合在 MoonBit 的不同目标
环境中复用。

## 七、验收准备情况

项目已经包含 MoonBit 源码、README、可运行示例、测试、CI 配置、MIT 许可证、
第三方依赖说明、设计文档、API 文档、测试记录、发布记录、路线图和提交记录。
本地已经通过格式检查、类型检查、构建、测试、示例运行和打包清单检查。

## 八、开源与原创性说明

Constraint Lens 是原创 MoonBit 实现，不是第三方项目移植。仓库中不包含复制
的第三方代码、图片、字体、音频、数据集或闭源素材。项目以 MIT 协议开源，
第三方依赖情况已在 `THIRD_PARTY.md` 中说明。

## 九、后续维护计划

后续版本计划增加独立文件输入适配器、自定义规则配置格式、多语言 README
测试样例和更严格的 Markdown 标题解析能力。核心引擎仍将保持离线、确定性和
无隐藏网络依赖的设计原则。

## 十、最终提交步骤

申报时提交以下地址即可：

- GitHub 仓库：`https://github.com/WB-ai-nb/constraint-lens`
- Mooncakes 文档页：`https://mooncakes.io/docs/WB-ai-nb/constraint-lens`
- Mooncakes manifest：`https://mooncakes.io/api/v0/manifest/WB-ai-nb/constraint-lens`

本地已完成 `moon login`、`moon publish --dry-run` 和 `moon publish`。正式发布
命令返回 `Server status: 200 OK`。
