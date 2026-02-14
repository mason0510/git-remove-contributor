#!/bin/bash

set -e

VERSION="1.0.0"
INSTALL_DIR="/usr/local/bin"
BINARY_NAME="git-remove-contributor"
REPO_URL="https://raw.githubusercontent.com/mason0510/git-remove-contributor/main"

# 颜色定义
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

echo "git-remove-contributor 安装脚本 v$VERSION"
echo ""

# 检查权限
if [ ! -w "$INSTALL_DIR" ]; then
    echo -e "${YELLOW}需要 sudo 权限安装到 $INSTALL_DIR${NC}"
    USE_SUDO="sudo"
else
    USE_SUDO=""
fi

# 下载脚本
echo -e "${YELLOW}下载 $BINARY_NAME...${NC}"
TMP_FILE=$(mktemp)
if ! curl -fsSL "$REPO_URL/$BINARY_NAME" -o "$TMP_FILE"; then
    echo -e "${RED}下载失败${NC}"
    exit 1
fi

# 添加执行权限
chmod +x "$TMP_FILE"

# 安装
echo -e "${YELLOW}安装到 $INSTALL_DIR...${NC}"
$USE_SUDO mv "$TMP_FILE" "$INSTALL_DIR/$BINARY_NAME"

# 验证
if command -v "$BINARY_NAME" > /dev/null 2>&1; then
    echo -e "${GREEN}安装成功！${NC}"
    echo ""
    echo "使用 '$BINARY_NAME --help' 查看帮助"
else
    echo -e "${RED}安装失败${NC}"
    exit 1
fi
