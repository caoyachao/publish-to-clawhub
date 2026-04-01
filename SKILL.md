---
name: publish-to-clawhub
description: 将项目发布到 ClawHub 的完整指南，包含安装 clawhub CLI、登录认证、发布 skill 的全流程
version: 1.0.0
author: a_game
tags: [clawhub, publish, skill, openclaw, cli]
---

# 发布到 ClawHub 完整指南

## 快速开始

### 1. 安装 ClawHub CLI

```bash
npm install -g clawhub
```

验证安装：
```bash
clawhub --help
```

### 2. 登录认证

**方式一：浏览器登录（推荐）**
```bash
clawhub login
```
会自动打开浏览器进行 GitHub OAuth 认证。

**方式二：Token 登录（无浏览器环境）**
```bash
clawhub login --token clh_xxxxxxxx
```

验证登录状态：
```bash
clawhub whoami
```

### 3. 发布 Skill

```bash
clawhub publish <path> \
  --slug <skill-slug> \
  --name "Skill Display Name" \
  --version <semver> \
  --changelog "更新说明" \
  --tags "tag1,tag2,tag3"
```

## 完整发布流程示例

```bash
# 1. 确保已安装 clawhub
npm install -g clawhub

# 2. 登录
clawhub login

# 3. 进入项目目录
cd /path/to/your/project

# 4. 确保 SKILL.md 存在且格式正确
cat SKILL.md

# 5. 发布
clawhub publish . \
  --slug my-awesome-skill \
  --name "My Awesome Skill" \
  --version 1.0.0 \
  --changelog "Initial release" \
  --tags "automation,productivity"

# 6. 验证发布
clawhub inspect my-awesome-skill
```

## SKILL.md 格式要求

每个要发布的 skill 必须包含 `SKILL.md` 文件，格式如下：

```markdown
---
name: skill-name                    # 技能标识符（小写+连字符）
description: 简短描述              # 50字以内
version: 1.0.0                      # 语义化版本
author: your-name                   # 作者名
tags: [tag1, tag2]                  # 标签数组
---

# Skill 标题

## 简介

详细描述这个 skill 的功能和用途。

## 使用方法

1. 步骤一
2. 步骤二
3. 步骤三

## 示例

```bash
# 命令示例
```

## 注意事项

- 重要提示 1
- 重要提示 2
```

## 发布前检查清单

- [ ] 项目根目录包含 `SKILL.md`
- [ ] `SKILL.md` 包含正确的 frontmatter（name, description）
- [ ] 版本号遵循语义化版本规范（semver）
- [ ] 代码中不包含敏感信息（API keys、tokens、密码）
- [ ] 已登录 clawhub（`clawhub whoami` 显示用户信息）
- [ ] slug 全局唯一（建议使用 `username-skill-name` 格式避免冲突）

## 常用命令

### 搜索 Skills
```bash
clawhub search "关键词"
```

### 安装 Skill
```bash
clawhub install <slug>
# 或
npx clawhub@latest install <slug>
```

### 查看 Skill 详情
```bash
clawhub inspect <slug>
```

### 更新 Skill
```bash
clawhub update <slug>
# 或更新所有
clawhub update --all
```

### 删除发布的 Skill
```bash
clawhub delete <slug>
# 软删除，可以恢复
clawhub undelete <slug>
```

### 列出已安装的 Skills
```bash
clawhub list
```

## 版本管理

### 语义化版本规范

- `MAJOR.MINOR.PATCH`
- **MAJOR**: 破坏性变更
- **MINOR**: 新增功能，向后兼容
- **PATCH**: 问题修复，向后兼容

### 版本升级示例

```bash
# 修复 bug
clawhub publish . --version 1.0.1 --changelog "Fix login issue"

# 新增功能
clawhub publish . --version 1.1.0 --changelog "Add dark mode support"

# 破坏性变更
clawhub publish . --version 2.0.0 --changelog "Breaking: new API format"
```

## 常见问题

### Q: 发布时提示 "Not logged in"
**A:** 先运行 `clawhub login` 登录

### Q: slug 已被占用
**A:** 使用更唯一的 slug，建议格式：`username-skill-name`

### Q: 版本已存在
**A:** 更新版本号，确保每次发布都递增版本

### Q: 如何更新已发布的 skill？
**A:** 使用相同的 slug，增加版本号重新发布

### Q: SKILL.md 格式错误
**A:** 确保 frontmatter 位于文件最开头，用 `---` 包裹

## 高级用法

### 批量发布多个 Skills

```bash
# 使用 sync 命令扫描并发布所有本地 skills
clawhub sync
```

### 标记 Fork

如果你的 skill 是基于其他 skill 修改的：

```bash
clawhub publish . \
  --slug my-fork \
  --fork-of original-skill@1.0.0
```

### 非交互式发布（CI/CD）

```bash
clawhub publish . \
  --slug my-skill \
  --version 1.0.0 \
  --no-input \
  --yes
```

## 参考资料

- ClawHub 官网: https://clawhub.ai
- 完整 CLI 文档: https://github.com/openclaw/clawhub/blob/main/docs/cli.md
- OpenClaw 项目: https://github.com/openclaw/openclaw

## 许可证

MIT License
