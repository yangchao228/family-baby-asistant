# 家庭培养协作官

基于 OpenClaw / Codex Skill 的家庭培养协作技能。

这个仓库现在是 `family-cultivation-coach` 的独立维护仓库。它的目标不是输出泛泛育儿建议，而是把孩子画像、家庭约束、培养目标和执行偏好整理成真实可执行的每周培养课表。

## Skill

- 名称：`family-cultivation-coach`
- 中文名：家庭培养协作官
- 当前发布版本：`1.6.1`
- 入口文件：`SKILL.md`
- 默认打包格式：`.skill`
- ClawHub：已发布，可直接安装

## 适合场景

- 整理孩子画像和家庭作息
- 生成每周培养课表
- 处理兴趣班、陪伴时间、学习任务之间的冲突
- 设计可执行的游戏化激励
- 每日 20:00 生成速记卡，支持数字 + 字母快速记录
- 回复速记卡后自动生成日报
- 每周复盘前检查记录完整性
- 支持飞书多维表格和 Notion 两种记录后端
- 基于新约束做增量调整

## 用户使用指南

这部分建议直接作为 ClawHub 发布说明阅读。先看这段，用户不需要先翻 `SKILL.md`。

### 这个 Skill 怎么用

一句话：把零散的育儿想法，变成每周能执行、每天能记录、每周能复盘的协作节奏。

它主要做 4 件事：

1. 收集孩子画像、家庭约束和培养目标
2. 生成真实可执行的每周培养课表
3. 每天记录执行情况并自动生成日报
4. 每周复盘并支持增量调整

### 第一次使用

首次直接发：

```text
我想给孩子建一个每周培养计划
```

Skill 会按 5 组问题逐轮收集信息，大约 10 分钟生成第一版课表。

如果你已经有孩子课表、家庭作息或孩子画像文档，直接上传即可，Skill 会尽量跳过提问，直接生成第一版结果。

### 日常怎么用

每天只需要做一件事：晚上记录。

- 飞书模式：每天 20:00 收到速记卡，直接回复 `1 9 B 今天主动说了一句英文`
- Notion 模式：自己发一句 `记录今天：英语完成，钢琴没练，情绪正常`
- 回复后会自动生成日报，用于同步伴侣和安排明天

### 每周怎么用

- 周日发 `做本周复盘`，系统会先检查记录完整性，再输出复盘结论
- 有课程、作息或目标变化时，直接说 `跆拳道改到周四17:30` 或 `这两周先暂停数学`
- 系统会先给变更说明，再输出完整新版课表

### 常用指令

| 场景 | 发什么 |
|------|-------|
| 新建第一版课表 | `我想给孩子建一个每周培养计划` |
| 记录今天 | `今天：1 9 B 今天主动说了一句英文` |
| 自然语言记录 | `记录今天：英语完成，钢琴没练，情绪正常` |
| 周复盘 | `做本周复盘` |
| 查看当前课表 | `显示当前课表` |
| 调整兴趣班 | `跆拳道从周二改到周四17:30` |
| 更新培养重点 | `现在最重要的是社交自信，把英语优先级降一点` |

### 完整指南

完整版本见 [USER_GUIDE.md](/Users/yangchao/github/family-baby-asistant/USER_GUIDE.md)，其中包含：

- 飞书速记卡示例
- 日报示例
- 周复盘节奏
- 常用指令速查
- 使用边界和最佳实践

## 目录结构

```text
.
├── SKILL.md
├── skill.json
├── rules/
├── templates/
├── examples/
├── USER_GUIDE.md
├── DEVELOPMENT_LOG.md
├── feishu_config.example.md
├── README.md
└── LICENSE
```

## 安装方式

推荐直接通过 ClawHub 安装：

```bash
clawhub install family-cultivation-coach
```

安装后不要先看文档，直接发：

```text
我想给孩子建一个每周培养计划
```

如果需要检查安装结果，可以运行：

```bash
clawhub inspect family-cultivation-coach
```

本地目录安装仍然可用，适合调试或未发布前验证：

支持目录式 skill 的工具可以直接把本仓库作为 skill 目录使用，或者复制到本地 skill 目录：

```bash
mkdir -p ~/.codex/skills/family-cultivation-coach
cp -R ./* ~/.codex/skills/family-cultivation-coach/
```

首次验证建议显式点名：

```text
$family-cultivation-coach 帮我根据孩子课表和家庭作息生成一版每周培养计划
```

## 飞书配置提醒

安装 Skill 后不会自动弹出配置向导。首次启用飞书多维表格、每日速记卡、日报推送或 OpenClaw 定时能力前，请先完成本地配置：

```bash
cp feishu_config.example.md feishu_config.md
```

然后在 `feishu_config.md` 中填入自己的飞书域名、App Token 和各表 Table ID。`feishu_config.md` 是本地私有文件，已加入 `.gitignore`，不要提交到公开仓库。

如果没有飞书机器人环境，可以先使用 Notion 模式，或只使用课表生成和每周复盘模板。

## 维护规则

- `SKILL.md` 是主入口。
- `skill.json` 是机器可读元数据。
- `rules/` 放排程和奖励规则。
- `templates/` 放可复用输出模板。
- `examples/` 放示例输入输出。
- `USER_GUIDE.md` 放日常使用方式，包含速记卡、日报和周复盘。
- `DEVELOPMENT_LOG.md` 保留开发过程和产品决策记录。
- `feishu_config.example.md` 放飞书多维表格配置模板；真实 `feishu_config.md` 为本地私有文件，不提交公开仓库。
- 修改核心能力后，同步更新 README 和示例。

---

## 关于作者

`作者名(全网同名)`：AI生命克劳德

`微信公众号`：AI生命克劳德

我的内容更新第一平台，最全最快，请扫码优先关注！

![微信公众号二维码](https://images.reai.group/images/2026/04/22/%7B20260422-235508_WMLwQt.jpg)

`小红书`：AI生命克劳德

![小红书二维码](https://images.reai.group/images/2026/04/22/%7B20260422-235508_5JImsn.jpg)

`知乎`：AI生命克劳德

![知乎二维码](https://images.reai.group/images/2026/04/22/%7B20260422-235508_XcD04C.png)
