#!/bin/bash
# GitHub推送脚本

echo "=== OpenHiSim项目推送脚本 ==="

# 检查当前状态
echo "1. 检查Git状态..."
git status

# 如果还没有提交，创建提交
if [[ $(git rev-parse --abbrev-ref HEAD) == "master" ]] && [[ -z $(git log --oneline -1 2>/dev/null) ]]; then
    echo "2. 创建初始提交..."
    git add .
    git commit -m "Initial commit: Integrate HiSim LLM performance simulation tool
    
    - Integrated HiSim simulation tool from Alibaba tair-kvcache project
    - Added comprehensive documentation and usage guides  
    - Included Apache 2.0 license compliance
    - Setup complete project structure for LLM inference performance analysis"
fi

# 推送前的准备工作
echo "3. 配置Git凭据..."
git config --global credential.helper store
git config --global user.name "kylindu"
git config --global user.email "kylindu@126.com"

echo "4. 尝试推送..."
git push -u origin master

if [ $? -eq 0 ]; then
    echo "✅ 推送成功！"
    echo "项目已推送到: https://github.com/kylindu/insight"
else
    echo "❌ 推送失败，请手动执行以下命令："
    echo "   git push -u origin master"
    echo ""
    echo "如果遇到认证问题，请："
    echo "1. 配置GitHub PAT (Personal Access Token)"
    echo "2. 或者使用SSH密钥认证"
    echo "3. 或者在浏览器中登录GitHub后再尝试推送"
fi