# GitHub Personal Access Token 创建详细指南

## 📍 最新GitHub PAT创建步骤 (2024年)

### 方法1：通过Developer settings（推荐）
1. 登录GitHub账户
2. 点击右上角头像 → **Settings**
3. 在左侧菜单找到 **Developer settings**（页面底部）
4. 点击 **Personal access tokens** → **Tokens (classic)**
5. 点击 **Generate new token** → **Generate new token (classic)**

### 方法2：直接URL访问
访问这个链接直接进入PAT页面：
https://github.com/settings/tokens

### 方法3：新版Fine-grained tokens（如果需要）
1. **Settings** → **Developer settings** 
2. **Personal access tokens** → **Fine-grained tokens**
3. 点击 **Generate new token**

## 🔧 Token权限配置

### 对于Classic Token，选择这些权限：
- ✅ **repo** - 完整的仓库访问权限
- ✅ **admin:org** (可选) - 组织管理权限
- ✅ **gist** (可选) - Gist访问权限

### 对于Fine-grained Token：
- **Repository permissions**: 
  - Contents: Read and write
  - Metadata: Read-only
- **Organization permissions** (如需要): Read and write

## 💡 使用Token推送

获得Token后，在终端执行：
```bash
git push -u origin master
```

当提示输入密码时，**粘贴您的Token**（不是GitHub账户密码）

## 🔄 替代方案

如果仍然找不到PAT选项：
1. 尝试使用GitHub CLI: `gh auth login`
2. 使用SSH密钥认证（更安全）
3. 检查是否启用了2FA（可能影响传统密码认证）

## ⚠️ 重要提醒
- Token只显示一次，请立即保存
- 不要在代码中硬编码Token
- 定期轮换Token以保证安全