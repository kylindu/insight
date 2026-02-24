#!/bin/bash
# 一键推送终极解决方案

echo "🚀 OpenHiSim一键推送助手"
echo "======================="
echo

# 检查网络连接
echo "🌐 检查网络连接..."
if ! ping -c 1 github.com &>/dev/null; then
    echo "❌ 无法连接到GitHub，请检查网络"
    exit 1
fi
echo "✅ 网络连接正常"
echo

# 显示当前状态
echo "📋 项目状态概览:"
echo "提交次数: $(git rev-list --count HEAD)次"
echo "文件总数: $(git ls-files | wc -l)个"
echo "最近提交: $(git log -1 --pretty=format:'%h - %an, %ar : %s')"
echo

# 自动添加和提交任何未跟踪的文件
if [[ -n $(git status --porcelain) ]]; then
    echo "📝 发现未跟踪文件，正在自动处理..."
    git add .
    git commit -m "Auto-sync: $(date '+%Y-%m-%d %H:%M')" --no-verify
    echo "✅ 文件已提交"
    echo
fi

# 主推送逻辑
echo "📤 开始推送..."
echo "如果出现认证提示，请参考以下信息："
echo
echo "🔐 GitHub认证说明："
echo "用户名：您的GitHub账号用户名"
echo "密码：GitHub Personal Access Token（不是账户密码）"
echo
echo "📁 如何获取Token："
echo "1. 访问：https://github.com/settings/tokens"
echo "2. 点击：Generate new token (classic)"  
echo "3. 选择权限：勾选 repo（完整仓库访问）"
echo "4. 生成并复制Token（只会显示一次！）"
echo
echo "⚡ 快捷方式："
echo "也可以使用SSH密钥认证，更安全便捷"
echo
echo "=========================================="
echo

# 执行推送
if git push -u origin master; then
    echo
    echo "🎉 恭喜！项目已成功推送到GitHub！"
    echo "访问地址：https://github.com/kylindu/insight"
    echo
    echo "📊 推送统计："
    echo "总提交数：$(git rev-list --count HEAD)"
    echo "总文件数：$(git ls-files | wc -l)"
    echo "项目大小：$(du -sh .git 2>/dev/null | cut -f1)"
else
    echo
    echo "❌ 推送失败"
    echo "常见解决方案："
    echo "1. 检查网络连接"
    echo "2. 确认GitHub用户名和Token正确"
    echo "3. 查看详细错误信息"
    echo "4. 参考项目中的GITHUB_PAT_GUIDE.md文件"
    exit 1
fi