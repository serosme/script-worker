# script-worker

通过 Cloudflare Workers 在 `https://script.seros.me` 分发 [scripts](scripts/) 目录下的环境配置脚本。`packages.ps1` 可通过 Scoop 安装 [jindao](https://github.com/serosme/jindao) 和 [luozi](https://github.com/serosme/luozi)。

## 使用

按需选择单条命令。以下示例直接执行远程脚本，运行前请核对对应源码和目标环境。

### Bash

```bash
# Docker
curl -fsSL https://script.seros.me/docker.sh | sudo bash

# Git 身份，替换示例姓名和邮箱
curl -fsSL https://script.seros.me/git.sh | bash -s -- -n "Your Name" -m "you@example.com"

# mise
curl -fsSL https://script.seros.me/mise.sh | sudo bash

# WSL 配置
curl -fsSL https://script.seros.me/wsl-conf.sh | sudo bash
```

### PowerShell

```powershell
# 交互选择要安装的软件
Invoke-RestMethod https://script.seros.me/packages.ps1 | Invoke-Expression

# 安装 Debian WSL 实例。脚本按日期生成初始凭据，使用前请修改。
Invoke-RestMethod https://script.seros.me/wsl.ps1 | Invoke-Expression
```

### Helium

`/helium.json` 动态读取 [Scoop Extras 清单](https://github.com/ScoopInstaller/Extras/blob/master/bucket/helium.json)，保留上游版本、下载地址和校验值，移除 `persist` 和启动参数，让命令行、快捷方式和系统链接统一使用 `%LOCALAPPDATA%\imput\Helium\User Data`。

```powershell
scoop install https://script.seros.me/helium.json
scoop update helium
```

## 本地开发

运行 `pnpm install` 安装依赖，`pnpm dev` 启动本地 Worker。确认脚本路径可访问后，用 `pnpm deploy` 发布。
