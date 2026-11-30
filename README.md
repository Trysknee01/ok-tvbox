# 自建 OK影视 TVBox 源（参照饭太硬）

一套可被 **OK影视 / FongMi / 影视仓** 加载的 TVBox 单仓源，站点内容以饭太硬 `fty.json` 为蓝本精简重写，共 **49 个影视站 + 5 路直播 + 1 个 JSON 解析 + 网盘资源**。

## 源地址（直接导入 `config.json`）

任选其一，复制到 OK影视 的「配置地址 / 仓库」即可：

| 线路 | 地址 |
| --- | --- |
| **jsDelivr CDN（推荐，最快）** | `https://cdn.jsdelivr.net/gh/Trysknee01/ok-tvbox@main/config.json` |
| GitHub Pages | `https://trysknee01.github.io/ok-tvbox/config.json` |
| GitHub 原始文件 | `https://raw.githubusercontent.com/Trysknee01/ok-tvbox/main/config.json` |

> 导入的是 `config.json` 这一个文件；`jar/`、`FTY/`、`tvfan/` 会按相对路径自动拉取，均托管在本仓库同目录下，无需额外配置。

## 在 OK影视 中导入

1. 打开 OK影视 → 右上角「设置」。
2. 找到「配置地址 / 仓库 / 线路」相关入口。
3. 粘贴上面的任一 `config.json` 完整 URL。
4. 保存后返回首页，站点即出现在列表。

## 目录结构

```
ok-tvbox/
├── config.json            # 主配置（导入这个文件）
├── jar/
│   └── fan.txt            # 饭太硬专用 Spider jar（含解密 .so，约 1.1MB）
├── FTY/                   # 饭太硬的 drpy2 脚本与数据（虎牙/斗鱼/兔小贝/课堂等）
├── tvfan/
│   └── Cloud-drive.txt    # 网盘资源（115 网盘分享）
├── 启动服务.bat            # 本地一键启动脚本（可选）
└── README.md
```

## 本地一键启动（可选，电脑与电视/盒子同一局域网）

双击 `启动服务.bat`，或在仓库目录执行：

```bash
python -m http.server 8000
```

然后在 OK影视 填入：

```
http://<本机局域网IP>:8000/config.json
```

> 电脑和电视/盒子须在同一 Wi-Fi/局域网；Windows 防火墙若拦截请允许 Python 通过。

## 包含内容

- **影视站点（49 个）**：光影、厂长、海绵、立播、瓜子、比特、糯米、文采、奶酪、热播、视界、播客、剧圈、荐片、奥特、新6V、咕咕、Dm84、Anime1 等（饭太硬全部 Guard 站点，已剔除缺失 `XPathGuard` 类的无效站 `cc`）。
- **直播（5 路）**：V4 聚合、范明明 IPv6、Aptv、综合直播、Migu 直播；EPG 用 51zmt，台标用 epg.v1.mk。
- **解析（1 个）**：JSON 解析（左岸 tyun77）。
- **网盘资源**：115 网盘分享（`tvfan/Cloud-drive.txt`）。

## 说明

- 站点 `ext` 中的 base64 字符串为饭太硬加密参数，由 `jar/fan.txt` 内置的解密逻辑（`assets/*.so`）在 App 端本地解密，**无需额外解密接口**，照搬即可正常使用。
- 部分站点（如光影/奶酪/茉莉等）依赖其上游站是否存活，失效属上游问题。
- 如需增删站点，直接编辑 `config.json` 的 `sites` 数组即可，字段规范见 OK影视 官方文档 <https://fongmi.github.io/TV/config/>。
