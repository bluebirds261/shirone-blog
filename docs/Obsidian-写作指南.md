# Obsidian 写作指南（Shirone 博客）

> 仓库：`bluebirds261/shirone-blog`
> 文章目录：`shirones/content/posts/`，动态：`shirones/content/moments/`
> push 到 `main` 后 GitHub Actions 会自动构建发布（约 1–2 分钟）

Obsidian 只是编辑器，**不需要装任何插件也能用**；要自动同步到 GitHub 才需要 Git 插件。

---

## 一、桌面端（Windows / macOS / Linux）

1. 安装 [Obsidian](https://obsidian.md/)
2. 克隆仓库到本地：
   ```bash
   git clone https://github.com/bluebirds261/shirone-blog.git
   ```
3. Obsidian → **Open folder as vault** → 选择 `shirone-blog` 目录
4. 可选：安装社区插件 **Obsidian Git**，配置 GitHub 用户名 + Personal Access Token（`repo` 权限），开启：
   - 启动时自动 pull
   - 定时自动 commit + push（例如每 10 分钟）
5. 在 `shirones/content/posts/` 下新建 Markdown 文件写文章

**建议的 Obsidian 设置**（Settings）：
- Files & Links → Excluded files：`node_modules/`、`dist/`、`.git/`、`public/`（可选）
- Files & Links → Default location for new notes：`shirones/content/posts`
- Files & Links → Attachment folder path：`public/images/uploads`
  - 文章里引用图片用：`![说明](/images/uploads/图片名.png)`

---

## 二、手机端

### 方案 A（推荐）：不用 Obsidian，用 Pages CMS 浏览器写
见 [Shirone博客-使用说明.md](./Shirone博客-使用说明.md) 的「Pages CMS」一节——手机浏览器打开就能写、能传图，最省事。

### 方案 B：安卓 Obsidian + Obsidian Git
1. 安装 Obsidian（Android）和社区插件 **Obsidian Git**
2. 在手机上 `git clone` 仓库（可用 Termux 或文件管理器 + 支持 git 的工具），用 Obsidian 打开该文件夹
3. Obsidian Git 设置里填 GitHub 用户名与 Personal Access Token（`repo` 权限），手动 pull/push
4. 注意：手机端大仓库同步较慢，`node_modules` 不要提交（仓库里本来就没有）

### 方案 C：电脑端 Obsidian + 手机只读
电脑 Obsidian 写作并 push，手机浏览器直接看 `https://blog.jp.21260993.xyz`（发布后 1–2 分钟生效）。

---

## 三、文章 frontmatter 模板

```markdown
---
title: "文章标题"
published: 2026-12-01
description: "一句话摘要"
category: 随笔
tags: ["标签1", "标签2"]
pinned: false
draft: false
---

正文，用 Markdown 写。

## 小标题

正文内容……
```

说明：
- `title`、`published` 必填
- `draft: true` 只构建不发布（文章不显示）
- `pinned: true` 置顶
- `tags` 在 Obsidian 里手写即可；Pages CMS 里暂不支持标签编辑（可在 GitHub 网页补）
- 图片放 `public/images/uploads`，用 `/images/uploads/xxx.png` 引用

---

## 四、发布与排错

- push 后看 Actions：https://github.com/bluebirds261/shirone-blog/actions
- 失败多为 Markdown/frontmatter 格式问题，按日志里报错的文件改
- 本地预览（可选）：
  ```bash
  export PATH=/opt/node26/bin:$PATH
  cd shirone-blog && pnpm dev   # http://localhost:4321
  ```
- 冲突处理：先 `git pull --rebase`，再提交推送
