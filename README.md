# 桌宠

[English](README.en.md)

住在桌面上的羊毛毡宠物。猫、狗、兔子、鸭子、小鸟、仓鼠和天竺鼠，共 33 个品种，还能选小时候的样子。它们会轻轻出声、会自己互相玩，小屋窗外有四季和天气；可以自己摆盘配餐、让两只一起吃饭、收集拍立得、一起玩玩具、让它跟着鼠标跑、拿零食教动作、捉迷藏、玩叠叠乐，Windows 和 Mac 都能用，有中文和英文界面。

## 下载

- **Windows（10 或 11）**：[DesktopPet-Windows.zip](https://github.com/clarvo888/desktoppet-releases/raw/main/DesktopPet-Windows.zip)
- **Mac（11 或更新，苹果芯片和 Intel 都行）**：[DesktopPet-Mac.zip](https://github.com/clarvo888/desktoppet-releases/raw/main/DesktopPet-Mac.zip)

## 第一次安装

程序没有付费签名，第一次打开时系统会拦一下，放行一次就好。

**Windows**
1. 解压下载的 zip，双击里面的 `DesktopPet-Windows.exe`。
2. 如果出现蓝色的「Windows 已保护你的电脑」，点「更多信息」，再点「仍要运行」。
3. 装好后宠物小屋会自己打开，先领养一只。

**Mac**
1. 双击下载的 zip 解压，把 `DesktopPet` 拖进「应用程序」。一定要拖进去，不然以后没法自动更新。
2. 双击打开。系统说无法验证时先点「完成」。
3. 打开「系统设置」→「隐私与安全性」，拉到最下面，点「仍要打开」。

**以前装过 0.3 或更早的版本**：先在托盘图标里退出桌宠，再按上面的步骤装一遍，直接盖过旧的。宠物、饰品和提醒都会留着。Windows 如果问要不要先卸载旧版，两种都行，只是别勾「删除应用程序数据」。

## 想真的聊天（可选）

不填 Key 也能玩，宠物会按自己的品种和性格说话。想让它真的陪聊、帮写邮件草稿：打开「设置」→「AI 聊天」，选一家，把自己的 Key 贴进去，点「保存」。程序会自动挑一个能用的模型。

**不想花钱的话**，这几家有免费额度（2026 年 12 月查到的，各家以后可能会改）：

| 哪一家 | 免费多少 | 去哪拿 Key |
|---|---|---|
| Groq | 每个模型每天约 100 句，不用绑卡 | [console.groq.com](https://console.groq.com/keys) |
| 智谱 GLM | GLM-4.7-Flash 免费 | [open.bigmodel.cn](https://open.bigmodel.cn/usercenter/apikeys) |
| 魔搭 ModelScope | 每天送额度，要绑定阿里云并实名 | [modelscope.cn](https://modelscope.cn/my/myaccesstoken) |
| Gemini | Flash 系列有免费额度，内容可能被 Google 用来改进产品 | [aistudio.google.com](https://aistudio.google.com/apikey) |
| OpenRouter | 标着「免费」的模型，每天约 50 句 | [openrouter.ai](https://openrouter.ai/settings/keys) |
| 英伟达 NVIDIA | 免费试用，有次数限制 | [build.nvidia.com](https://build.nvidia.com/settings/api-keys) |
| Ollama 云端 | 每个月一点额度 | [ollama.com](https://ollama.com/settings/keys) |
| Cohere | 试用 Key 每月 1000 句 | [dashboard.cohere.com](https://dashboard.cohere.com/api-keys) |

- 付费的也能用：Claude、ChatGPT（OpenAI）、DeepSeek、Kimi、通义千问、硅基流动、Grok，还能自己填接口地址。费用从你自己的账户扣。
- 要的是 API Key，在那一家的开放平台申请，跟 ChatGPT Plus 这类会员不是一回事。
- 说话不像它：先在「设置」里换个模型，再到「聊天」页点「说话方式」，写上你想要的样子，比如「叫我老大」。喜欢哪句回答，就点「就要这样说」。
- Key 只存在你电脑的系统钥匙串里。聊天内容会发给你选的那一家。

## 换语言

「设置」最上面可以选简体中文或 English，马上生效。

## 以后更新

不用再来这里。从 0.4.0 起，程序会在后台下好新版本，下次打开时自动换上，宠物、饰品和提醒都会留着。

- 想马上换：打开「设置」，点「现在换上」。
- 不想自动更新：在「设置」里关掉。
- 更新没装上：回到这里重新下载，按上面的步骤盖着旧版装一遍。
- Mac 更新后，如果你填过聊天用的 Key，系统可能会再问一次能不能读钥匙串，输入电脑密码后点「始终允许」。

更新只从这个仓库下载，装之前会核对签名，对不上的不装。
