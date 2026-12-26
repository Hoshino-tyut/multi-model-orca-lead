# Multi-Model Orca Lead

一套开箱即用的 **多模型并行开发总控 Skill**（兼容 Antigravity、Claude Code、Codex CLI 等支持 `.agents/skills` 规范的 AI 编程助手）。

让一个主控 Agent 担任 **Tech Lead / 调度总控**，借助 **Orca** 的 Git Worktree 能力，把研发、UI 精修、产品/发版体检、全网调研与打包测试拆分成**零文件冲突的并行子工作树**，自动分配给本机已安装的多个模型（`codex` / `grok` / `minimax-code` / `copilot` / `dsh` / `claude`），并统一验收测试、合并主干、清理工作树。

## 为什么做这个 Skill？

- **省心**：你只当“产品总监”拍板方向，不用手动切分支、盯合并冲突、反复交代模型分工。
- **省额度**：按模型强项分派任务，连续精修同一文件时优先复用会话（`orca agent send`），避免重复读仓库烧额度。
- **零冲突 & 防踩坑**：内置文件领地划分铁律、Windows PowerShell 引号防拆参、低内存串行全量回归、孤儿进程解锁工作树、Git 推送断连兜底等实战经验。

## 环境依赖（极简通用）

只需要两个基础条件，支持 Windows / macOS / Linux：

1. **Git** 与 **[Orca](https://orca.app/)**（提供 `orca` CLI 工作树与多 Agent 调度能力）
2. 本机至少安装 **2 个** Orca 可调用的 Agent CLI（可通过 `orca agent installed --json` 查看，例如 `codex`、`grok`、`copilot`、`minimax-code`、`dsh`、`claude` 等）

> 本 Skill 不绑定任何本机路径或特定项目，换电脑、换系统、换项目都能直接复用。

## 快速安装

### 方式一：一键脚本安装到全局（所有项目通用）

**Windows (PowerShell)**：
```powershell
git clone https://github.com/Hoshino-tyut/multi-model-orca-lead.git
cd multi-model-orca-lead
powershell -ExecutionPolicy Bypass -File .\install.ps1
```

**macOS / Linux**：
```bash
git clone https://github.com/Hoshino-tyut/multi-model-orca-lead.git
cd multi-model-orca-lead
bash ./install.sh
```

### 方式二：安装到单个项目（随仓库共享给团队）

- Windows：`.\install.ps1 -TargetDir "你的项目路径\.agents\skills"`
- macOS / Linux：`bash ./install.sh "你的项目路径/.agents/skills"`

## 怎么使用？

安装完成后，在 Antigravity 或其他支持 `.agents/skills` 的助手里新开对话，直接说：

- 「按老规矩多模型开工」
- 「你当老大用 Orca 工作树派活，安排大家并行干」
- 「使用 `multi-model-orca-lead` 拆分这几个模块并行开发」

主控 Agent 会自动：
1. 检查你当前机器已安装的模型与 Orca 仓库状态；
2. 划清文件修改边界，避免并行冲突；
3. 创建子工作树并派发给最擅长的模型；
4. 逐个跑单测验收、`--no-ff` 合并、清理临时工作树并同步推送。

## 许可协议

[MIT License](LICENSE) — 欢迎 Fork、二次定制和提 PR！
