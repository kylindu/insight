#!/bin/bash
# 详细的GitHub推送指导脚本

echo "=========================================="
echo "    OpenHiSim项目GitHub推送助手"
echo "=========================================="
echo

# 显示当前状态
echo "📋 当前Git状态:"
git status
echo

# 显示提交历史
echo "📝 提交历史:"
git log --oneline -5
echo

# 显示远程仓库
echo "🌐 远程仓库配置:"
git remote -v
echo

echo "🔧 准备推送..."
echo "请按照以下步骤操作："
echo

echo "1. 设置Git用户信息（如果还没设置）:"
echo "   git config --global user.name \"Your Name\""
echo "   git config --global user.email \"your.email@example.com\""
echo

echo "2. 推送到GitHub（需要输入认证信息）:"
echo "   git push -u origin master"
echo

echo "   🔐 认证提示:"
echo "   - 用户名: 输入您的GitHub用户名"
echo "   - 密码: 输入GitHub Personal Access Token（不是账户密码）"
echo

echo "3. 如果没有PAT，可以创建一个:"
echo "   - 访问: https://github.com/settings/tokens"
echo "   - 点击 'Generate new token (classic)'"
echo "   - 选择适当的权限（repo权限即可）"
echo "   - 复制生成的token并保存"
echo

echo "4. 替代方案 - 使用SSH密钥:"
echo "   ssh-keygen -t rsa -b 4096 -C \"your_email@example.com\""
echo "   # 将 ~/.ssh/id_rsa.pub 内容添加到GitHub SSH Keys"
echo "   git remote set-url origin git@github.com:kylindu/insight.git"
echo "   git push -u origin master"
echo

echo "🔄 重试推送命令:"
echo "git push -u origin master"
echo

# 提供快速重试选项
read -p "是否现在重试推送? (y/N): " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]
then
    echo "正在尝试推送..."
    git push -u origin master
else
    echo "请手动执行: git push -u origin master"
fi