# GitHub Desktop 操作说明

## 处理邮箱不匹配弹窗

截图中的提示表示：当前 Git 配置里的提交邮箱和 GitHub 账号邮箱不一致。
处理方式如下：

1. 在弹窗的邮箱下拉框选择 `wubu1234@qq.com`。
2. 点击 `Update email`。
3. 如果弹窗再次出现，进入 `File > Options > Git`，确认 Name 为 `WB-ai-nb`，
   Email 为 `wubu1234@qq.com`。

本项目仓库已经单独设置了本地 Git 身份：

```text
user.name = WB-ai-nb
user.email = wubu1234@qq.com
```

## 把项目加入 GitHub Desktop

1. 打开 GitHub Desktop。
2. 点击 `File > Add local repository...`。
3. 选择本地路径：
   `C:\Users\11619\Documents\Codex\2026-08-10\moonbit-readme-ci-mooncakes-io-git-2\outputs\constraint-lens`
4. 点击 `Add repository`。
5. 确认当前分支显示为 `main`。

## 发布到 GitHub

1. 如果 GitHub 上还没有仓库，点击 GitHub Desktop 顶部的 `Publish repository`。
2. Repository name 填 `constraint-lens`。
3. 不勾选 `Keep this code private`，保持公开仓库。
4. 点击 `Publish repository`。

如果 GitHub 上已经创建了仓库，点击 `Push origin` 即可。

## 发布后检查

- GitHub 仓库地址应为：
  `https://github.com/WB-ai-nb/constraint-lens`
- GitHub Desktop 左上角 Current repository 应显示 `constraint-lens`。
- Changes 页面应显示 `0 changed files`。
- History 页面应能看到多条提交记录。
