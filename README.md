# Personal Agent Skills (`cv-paper-en` & `cv-thesis-zh`)

用于跨电脑、跨平台统一管理并在 **Antigravity**、**Codex** 和 **ChatGPT** 中复用的计算机视觉论文写作与审稿技能库。

## 包含的 Skills

| Skill | 适用场景 | 源文件目录 |
| :--- | :--- | :--- |
| `cv-paper-en` | 英文计算机视觉论文（CVPR / ICCV / ECCV / NeurIPS / ICLR / TPAMI）起草、润色、论证核查、审稿与 Rebuttal | `skills/cv-paper-en/` |
| `cv-thesis-zh` | 中文计算机视觉本科毕设 / 学位论文（开题、中期、正文各章、答辩讲稿与问答）撰写、润色与终审 | `skills/cv-thesis-zh/` |

## 仓库目录结构

```text
skills/
├── cv-paper-en/           # 标准 Agent Skill（SKILL.md + references/）
└── cv-thesis-zh/          # 标准 Agent Skill（SKILL.md + references/）
dist/
├── cv-paper-en.zip        # ChatGPT 网页/桌面端原生 Skills 直接上传包
└── cv-thesis-zh.zip
exports/chatgpt/
├── cv-paper-en.md         # 单文件合并版（适合 ChatGPT Projects / Custom GPT）
└── cv-thesis-zh.md
sync.ps1                   # Windows 一键同步与重新打包脚本
sync.sh                    # macOS / Linux 一键同步与重新打包脚本
```

---

## 1. 在新电脑同步到 Antigravity 和 Codex

克隆仓库后运行同步脚本，即可一次性把两个 skill 同步到：
- **Antigravity**：`~/.gemini/config/skills/`
- **Codex**：`~/.codex/skills/`
- **通用 Agent Skills**：`~/.agents/skills/`

### Windows (PowerShell)
```powershell
git clone https://github.com/3yf3/skills.git
cd skills
powershell -ExecutionPolicy Bypass -File .\sync.ps1
```

### macOS / Linux
```bash
git clone https://github.com/3yf3/skills.git
cd skills
chmod +x ./sync.sh
./sync.sh
```

> 后续在其他电脑更新了内容，只需运行 `.\sync.ps1 -Pull`（Windows）或 `./sync.sh --pull`（macOS/Linux）即可自动拉取并覆盖同步。

---

## 2. 在 ChatGPT（网页端 / 桌面端）中使用

### 方式 A：原生 Skills 上传（推荐，支持 Skills 功能的账号）
1. 打开 ChatGPT → **Skills / Plugins** → **Create** → **Upload from your computer**。
2. 分别上传本仓库 `dist/` 目录下的：
   - `dist/cv-paper-en.zip`
   - `dist/cv-thesis-zh.zip`
3. 保存后即可在对话中通过 `@cv-paper-en` / `@cv-thesis-zh` 或自然语言自动触发。

> 如果仓库为公开仓库且账号支持从 GitHub 导入，也可以在新对话中直接发送：
> `Help me install the skill from https://github.com/3yf3/skills/tree/main/skills/cv-paper-en`

### 方式 B：ChatGPT Projects / Custom GPT（通用，所有付费账号可用）
1. 在 ChatGPT 新建一个 **Project**（或 Custom GPT）。
2. 在 **Files / Knowledge** 中上传 `exports/chatgpt/cv-paper-en.md` 和 `exports/chatgpt/cv-thesis-zh.md`。
3. 在 **Instructions** 中添加以下路由说明：
   ```text
   当用户处理英文计算机视觉投稿论文（起草、润色、审稿、Rebuttal）时，严格遵循知识库文件 cv-paper-en.md 中的规范。
   当用户处理中文计算机视觉毕业论文/学位论文（开题、中期、各章撰写与答辩）时，严格遵循知识库文件 cv-thesis-zh.md 中的规范。
   严禁编造数据、实验设置或引用键。
   ```

---

## 3. 日常维护与更新流程

只需修改 `skills/` 下的源文件，然后运行同步脚本并提交推送：

```powershell
# Windows
powershell -ExecutionPolicy Bypass -File .\sync.ps1
git add .
git commit -m "Update skills"
git push
```
