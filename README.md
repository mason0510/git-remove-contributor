# git-remove-contributor

从 Git 仓库历史中移除指定贡献者的 CLI 工具。

## 功能

- 重写 Git 历史，替换指定贡献者的身份信息
- 自动创建备份分支，防止误操作
- 支持 dry-run 模式预览修改
- 清理 Co-authored-by 标签
- 可选自动推送到远程仓库

## 使用场景

- 移除 GitHub Copilot 自动审核提交的贡献者身份
- 统一个人项目的提交者信息
- 清理测试账号的提交记录

## 安装

### 快速安装

```bash
curl -fsSL https://raw.githubusercontent.com/yourusername/git-remove-contributor/main/install.sh | bash
```

### 手动安装

```bash
git clone https://github.com/yourusername/git-remove-contributor.git
cd git-remove-contributor
chmod +x git-remove-contributor
sudo mv git-remove-contributor /usr/local/bin/
```

## 用法

### 基本用法

```bash
git-remove-contributor \
    --target-email "copilot@github.com" \
    --replace-name "Your Name" \
    --replace-email "your@email.com"
```

### 预览模式（推荐）

先查看哪些提交会被修改：

```bash
git-remove-contributor \
    --target-email "copilot@github.com" \
    --replace-name "Your Name" \
    --replace-email "your@email.com" \
    --dry-run
```

### 自动推送

完成后自动强制推送到远程仓库：

```bash
git-remove-contributor \
    --target-email "copilot@github.com" \
    --replace-name "Your Name" \
    --replace-email "your@email.com" \
    --push
```

### 精确匹配

同时匹配姓名和邮箱：

```bash
git-remove-contributor \
    --target-email "copilot@github.com" \
    --target-name "GitHub Copilot" \
    --replace-name "Your Name" \
    --replace-email "your@email.com"
```

## 参数说明

| 参数 | 必填 | 说明 |
|------|------|------|
| `--target-email` | 是 | 要移除的贡献者邮箱 |
| `--target-name` | 否 | 要移除的贡献者姓名（精确匹配） |
| `--replace-name` | 是 | 替换为的姓名 |
| `--replace-email` | 是 | 替换为的邮箱 |
| `--push` | 否 | 完成后自动强制推送到远程 |
| `--dry-run` | 否 | 仅显示将被修改的提交，不实际执行 |
| `-h, --help` | 否 | 显示帮助信息 |
| `-v, --version` | 否 | 显示版本信息 |

## 工作原理

1. 查找匹配目标邮箱的所有提交
2. 使用 `git filter-branch` 重写提交历史
3. 替换 Author 和 Committer 信息
4. 移除 Co-authored-by 标签
5. 清理 filter-branch 备份
6. 可选推送到远程仓库

## 安全保障

- 操作前自动创建备份分支（`backup-before-remove-contributor-<时间戳>`）
- 需要手动输入 "yes" 确认
- 如果出错，可以快速回滚：
  ```bash
  git reset --hard backup-before-remove-contributor-<时间戳>
  ```

## 注意事项

- **此操作会重写 Git 历史**，所有后续提交哈希都会改变
- **仅适用于个人项目**或你完全控制的仓库
- **多人协作项目慎用**，需要所有协作者重新克隆仓库
- **执行前建议备份仓库**
- GitHub 可能需要几分钟刷新贡献者缓存

## 常见问题

### Q: 为什么需要移除 Copilot 贡献者？

A: GitHub Copilot 自动审核功能会以独立贡献者身份提交代码审查反馈，在个人项目中可能不希望显示这个贡献者。

### Q: 多人协作项目可以使用吗？

A: 不推荐。此操作会重写历史，其他协作者需要重新克隆仓库。如果必须使用，请提前通知所有协作者。

### Q: 如何回滚操作？

A: 工具会自动创建备份分支，使用以下命令回滚：
```bash
git reset --hard backup-before-remove-contributor-<时间戳>
git push origin main --force
```

### Q: 为什么推送后贡献者还在？

A: GitHub 会缓存贡献者信息，通常需要等待几分钟才会刷新。

## 许可证

MIT License

## 贡献

欢迎提交 Issue 和 Pull Request。

## 作者

mason0510
