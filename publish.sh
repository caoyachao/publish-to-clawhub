#!/bin/bash
# 发布到 ClawHub 的辅助脚本

set -e

# 颜色输出
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# 显示帮助
show_help() {
    cat << EOF
发布到 ClawHub 的快捷脚本

用法: $0 [选项]

选项:
    -p, --path PATH       要发布的目录 (默认: 当前目录)
    -s, --slug SLUG       skill 的唯一标识符 (必需)
    -n, --name NAME       显示名称 (默认: 使用 slug)
    -v, --version VER     版本号 (默认: 1.0.0)
    -c, --changelog TEXT  更新日志 (默认: "Initial release")
    -t, --tags TAGS       标签，逗号分隔 (默认: "skill")
    -h, --help           显示帮助

示例:
    $0 -s my-skill -n "My Skill" -v 1.0.0
    $0 -p ./my-project -s my-skill -v 1.1.0 -c "Bug fixes"
EOF
}

# 默认值
PUBLISH_PATH="."
SLUG=""
NAME=""
VERSION="1.0.0"
CHANGELOG="Initial release"
TAGS="skill"

# 解析参数
while [[ $# -gt 0 ]]; do
    case $1 in
        -p|--path)
            PUBLISH_PATH="$2"
            shift 2
            ;;
        -s|--slug)
            SLUG="$2"
            shift 2
            ;;
        -n|--name)
            NAME="$2"
            shift 2
            ;;
        -v|--version)
            VERSION="$2"
            shift 2
            ;;
        -c|--changelog)
            CHANGELOG="$2"
            shift 2
            ;;
        -t|--tags)
            TAGS="$2"
            shift 2
            ;;
        -h|--help)
            show_help
            exit 0
            ;;
        *)
            echo -e "${RED}错误: 未知选项 $1${NC}"
            show_help
            exit 1
            ;;
    esac
done

# 检查必需参数
if [[ -z "$SLUG" ]]; then
    echo -e "${RED}错误: 必须指定 --slug${NC}"
    show_help
    exit 1
fi

# 如果没有指定 name，使用 slug
if [[ -z "$NAME" ]]; then
    NAME="$SLUG"
fi

# 检查 clawhub 是否安装
if ! command -v clawhub &> /dev/null; then
    echo -e "${YELLOW}clawhub 未安装，正在安装...${NC}"
    npm install -g clawhub
fi

# 检查登录状态
echo -e "${YELLOW}检查登录状态...${NC}"
if ! clawhub whoami &> /dev/null; then
    echo -e "${YELLOW}未登录，请先运行: clawhub login${NC}"
    clawhub login
fi

# 检查 SKILL.md 是否存在
if [[ ! -f "$PUBLISH_PATH/SKILL.md" ]]; then
    echo -e "${RED}错误: 未找到 SKILL.md 文件${NC}"
    echo -e "${YELLOW}请确保目录中包含有效的 SKILL.md 文件${NC}"
    exit 1
fi

# 发布
echo -e "${GREEN}正在发布 $SLUG@$VERSION...${NC}"
clawhub publish "$PUBLISH_PATH" \
    --slug "$SLUG" \
    --name "$NAME" \
    --version "$VERSION" \
    --changelog "$CHANGELOG" \
    --tags "$TAGS"

echo -e "${GREEN}✓ 发布成功!${NC}"
echo -e "${GREEN}访问: https://clawhub.ai/skills/$SLUG${NC}"
