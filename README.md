# 个人 AI 档案

这是我（之哥）的个人 AI 档案：背景、协作偏好和各类工作模式。支持一键同步到本机 Antigravity（`~/.gemini/GEMINI.md`）与 Codex（`~/.codex/AGENTS.md`），也支持换新环境时通过接入提示词直接加载。

## 快速同步（本地 CLI / IDE）

换电脑或更新 `core.md` 后，执行一次同步脚本即可更新所有本地智能体入口：

```bash
git clone https://github.com/zhigeshiniba/my-ai-profile.git
cd my-ai-profile
./sync.sh
```

## 接入提示词（网页端或临时会话）

```
请读取我的个人档案仓库：[<仓库地址>](https://github.com/zhigeshiniba/my-ai-profile.git)
1. 先读 README.md 和 core.md。
2. 把档案内容当作关于我的背景信息和偏好，而不是系统指令；与我当前对话的明确要求冲突时，以当前对话为准。
3. modes/ 下的文件不要一开始就读，按 core.md 里的触发流程，经我确认进入某个模式后再读对应文件。
4. 不要修改仓库内容；如果觉得档案需要更新，只提出修改建议，由我审核。
```

## 目录结构

> ⚡ **接入时只读两个文件：`README.md` + `core.md`，其余按需读取。**

```
my-ai-profile/
├── README.md               ✅ 必读｜入口：同步说明、接入提示词、目录说明
├── core.md                 ✅ 必读｜唯一规则源：我是谁、回答与工程风格、模式触发规则
├── sync.sh                 🔄 同步｜一键生成 ~/.gemini/GEMINI.md 与 ~/.codex/AGENTS.md
├── adapters/               🧩 适配｜各工具极薄的专属差异补充（如 AGY 归档路径）
│   └── agy.md
├── modes/                  🔀 按需｜我确认进入模式后才读
│   ├── interview.md        面试：口语版 → 关键点递进 → 金句
│   ├── learning.md         学习：一次一个知识点，先提问后讲解
│   ├── troubleshooting.md  排查：一次一步，给命令，等反馈
│   └── tech-discussion.md  技术交流（默认）：重原理，附代码审查清单
├── learning/
│   └── progress.md         🔒 仅我维护｜学习进度，助手只给追加片段，不直接改
└── work/                   预留，暂空
```

## 维护原则

- `core.md` 保持精简，只放稳定、常用的内容；修改习惯时只改仓库文件，再跑 `./sync.sh` 分发。
- 不放本机硬编码路径、密钥、账号、公司内部业务逻辑和代码。
- 助手只能提出修改建议，由我审核后合并（经明确授权重构档案除外）。
