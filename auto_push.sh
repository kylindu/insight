#!/bin/bash
# 自动化GitHub推送脚本

echo "🚀 OpenHiSim自动化推送脚本"
echo "========================"

# 检查是否有未提交的更改
if ! git diff-index --quiet HEAD --; then
    echo "📝 检测到未提交的更改，正在自动提交..."
    git add .
    git commit -m "Auto-commit: $(date '+%Y-%m-%d %H:%M:%S')"
fi

# 显示当前状态
echo "📋 当前Git状态:"
git status --short
echo

echo "📊 提交历史:"
git log --oneline -3
echo

# 尝试不同的推送方法
echo "📤 尝试推送方法..."

# 方法1: 直接推送（可能会要求输入凭证）
echo "尝试方法1: 直接推送"
if git push -u origin master 2>/dev/null; then
    echo "✅ 推送成功！"
    exit 0
fi

# 方法2: 使用环境变量（如果已设置）
echo "尝试方法2: 环境变量认证"
if [ -n "$GITHUB_TOKEN" ]; then
    echo "使用GITHUB_TOKEN环境变量"
    git push -u https://oauth2:$GITHUB_TOKEN@github.com/kylindu/insight.git master
    if [ $? -eq 0 ]; then
        echo "✅ 使用Token推送成功！"
        exit 0
    fi
fi

# 方法3: 提供详细的手动指导
echo "❌ 自动推送失败"
echo
echo "🔧 请手动执行以下操作："
echo "================================"
echo
echo "1. 配置Git用户信息："
echo "   git config --global user.name \"Your Name\""
echo "   git config --global user.email \"your.email@example.com\""
echo
echo "2. 推送并输入认证信息："
echo "   git push -u origin master"
echo
echo "   🔐 认证提示时请输入："
echo "   - Username: 你的GitHub用户名"
echo "   - Password: GitHub Personal Access Token"
echo
echo "3. 如果没有PAT，创建一个："
echo "   访问 https://github.com/settings/tokens"
echo "   生成新的classic token，选择repo权限"
echo
echo "💡 或者使用SSH方式："
echo "   ssh-keygen -t rsa -b 4096 -C \"your_email@example.com\""
echo "   将公钥添加到GitHub，然后："
echo "   git remote set-url origin git@github.com:kylindu/insight.git"
echo "   git push -u origin master"
echo
echo "================================"
echo "当前项目状态良好，只需完成最后的推送步骤！"