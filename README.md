# 家庭培养协作官

`family-cultivation-coach` 把家庭时间约束、培养目标和孩子偏好整理成可执行的每周计划。

当前版本：`1.6.2`

## 默认安全模式

- 默认只在当前会话生成课表、调整建议和复盘。
- 不自动读取历史记录，不保存、上传或推送家庭数据。
- 优先使用昵称或代号，不需要真实姓名、学校、住址或联系方式。
- 飞书和 Notion 是可选能力，只有明确启用并确认本次操作范围后才会读写。
- 不要在聊天中粘贴 Notion Token、飞书 App Secret 或访问令牌。

## 快速开始

```text
帮我给孩子制定一版每周培养计划，只在当前对话处理
```

也可以：

```text
根据这份课表检查时间冲突，不要保存
把周三兴趣班改到周四，输出完整新版课表
基于我刚提供的本周记录做复盘，不连接外部服务
```

## 核心能力

- 逐轮收集最少必要信息
- 生成七天完整课表
- 处理兴趣班、陪伴时间和学习任务之间的冲突
- 给出可执行建议和风险提醒
- 基于新约束做增量调整
- 在用户明确授权后连接飞书或 Notion

## 外部存储

外部存储默认关闭。若确实需要：

1. 使用专用、最小权限的 Connector 或 Integration。
2. 通过环境或密钥存储配置凭据，不要发给 Skill。
3. 先用虚构数据测试。
4. 每次读取、写入、推送、覆盖或删除前确认目标和范围。
5. 明确保留期限、删除方式和撤销权限的方法。

详细边界见：

- `rules/feishu_integration.md`
- `rules/notion_integration.md`

## ClawHub

```bash
clawhub install family-cultivation-coach
```

安装后直接发送：

```text
我想给孩子建一个每周培养计划，只在当前对话处理
```

## 目录

```text
.
├── SKILL.md
├── skill.json
├── rules/
├── templates/
├── examples/
├── USER_GUIDE.md
└── LICENSE
```

## 作者入口

- 微信公众号：AI生命克劳德
- X：[https://x.com/yangchao228](https://x.com/yangchao228)
- GitHub：[https://github.com/yangchao228](https://github.com/yangchao228)
