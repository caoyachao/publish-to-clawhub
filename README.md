# Publish to ClawHub Skill

一个全局可用的 skill，用于指导如何将项目发布到 ClawHub。

## 安装

这个 skill 位于全局配置目录，无需额外安装。

## 使用方法

### 方式一：查看 SKILL.md

直接阅读 `SKILL.md` 文件，获取完整的发布指南。

### 方式二：使用快捷脚本

```bash
# 使用帮助
~/.config/agents/skills/publish-to-clawhub/publish.sh --help

# 发布当前目录的项目
~/.config/agents/skills/publish-to-clawhub/publish.sh \
  --slug my-skill \
  --name "My Skill" \
  --version 1.0.0 \
  --changelog "Initial release"

# 发布指定目录
~/.config/agents/skills/publish-to-clawhub/publish.sh \
  --path /path/to/project \
  --slug my-skill \
  --version 1.1.0 \
  --changelog "Bug fixes"
```

### 方式三：添加到 PATH

在 `~/.bashrc` 或 `~/.zshrc` 中添加：

```bash
export PATH="$HOME/.config/agents/skills/publish-to-clawhub:$PATH"
```

然后可以直接使用：

```bash
publish.sh -s my-skill -v 1.0.0
```

## 快速发布流程

```bash
# 1. 确保已安装 clawhub
npm install -g clawhub

# 2. 登录（只需一次）
clawhub login

# 3. 进入项目目录
cd /path/to/your/project

# 4. 确保有 SKILL.md
cat > SKILL.md << 'EOF'
---
name: my-skill
description: 我的 awesome skill
---

# My Skill

这里是使用说明...
EOF

# 5. 发布
clawhub publish . \
  --slug my-skill \
  --name "My Skill" \
  --version 1.0.0 \
  --changelog "Initial release" \
  --tags "productivity,automation"
```

## 包含内容

- ✅ 完整的发布流程文档
- ✅ 一键发布脚本
- ✅ 常见问题和解决方案
- ✅ 版本管理最佳实践

## 许可证

MIT
