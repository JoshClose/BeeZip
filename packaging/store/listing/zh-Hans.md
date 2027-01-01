<!--
BeeZip's Microsoft Store listing in Simplified Chinese (zh-Hans), translated by Claude (AI) from listing/en.md.
packaging/store/listing.md says where each field goes in Partner Center. Each `## Field` is
Partner Center's name for it in its listing CSV. Keep each paragraph on one line, as Partner
Center takes plain text. Limits: ShortDescription 1,000 characters, Description 10,000, each
Feature 200, up to 7 SearchTerms, ReleaseNotes 1,500.
-->
# BeeZip in the Microsoft Store: 简体中文

## ShortDescription

通过文件资源管理器的右键菜单或快速的桌面应用打开、解压缩和创建压缩包：zip、7z、RAR、tar、ISO、CAB、MSI、WIM、虚拟磁盘等数十种格式，以及 BeeZip 自己的 .bhive 格式，支持加密、签名和恢复数据。提供 33 种语言。附带 `beezip` 命令行和面向 AI 助手的 MCP 服务器。

## Description

BeeZip 是一款适用于 Windows 的压缩包管理器，可在采用 Intel、AMD 或 ARM 处理器的电脑上运行。在文件资源管理器中右键单击文件即可解压缩或压缩它们，也可以在 BeeZip 自己的窗口中打开压缩包，查看、预览、解压缩、编辑和转换其中的内容。

文件资源管理器的右键菜单，适用于 Windows 10 和 11

使用 BeeZip 打开、作为文件夹打开、解压缩到此处、解压缩到“a\”、解压缩到…、测试压缩包、添加到“a.zip”、添加到“a.bhive”、添加到“a.7z”、添加到“a.tar.zst”和压缩为…，可用于文件和文件夹，单个或多个均可；对于作为文件夹打开的压缩包，还可使用“关闭”。“解压缩到此处”很智能：包含多个项的压缩包会解压缩到以其命名的文件夹中。每个任务都有一个小窗口，显示进度，在需要时询问密码，并询问如何处理已存在的文件。可在“设置”中选择要显示的项。打开文件资源管理器的预览窗格后，选择压缩包即可看到其中的内容。

适用于大型压缩包的桌面应用

每个压缩包一个选项卡，带有文件夹树、条目列表，以及文本、十六进制或图像预览。百万个条目也能即时列出。解压缩全部内容或所选内容，将条目拖到文件资源管理器中，在其应用中打开条目并将更改放回压缩包。就地编辑 zip、7z、tar、cpio 和 ar 压缩包，并从磁盘上的文件夹更新压缩包：新文件和更改过的文件会加入其中。测试、信息、转换和基准测试。浅色和深色主题。将压缩包作为任何程序都能使用的文件夹打开，并在关闭时将更改放回压缩包。

BeeZip 自己的格式：.bhive

.bhive 可以连同名称一起加密，并可以有任意数量的解锁方式：密码、48 位恢复密钥、他人的公钥、证书，或保存在此电脑 TPM 中的密钥。它可以签名，以表明是谁制作的。它可以携带恢复数据来修补损坏。向其中添加内容时只写入你添加的部分，每次编辑都会保留为一个版本。每个文件都有 SHA-256，压缩包中已有的文件只存储一次。

格式

读取和写入 .bhive、zip（支持 AES-256）、7z（支持可隐藏名称的 AES-256）、tar、cpio、ar、CAB、ISO 9660、squashfs 和 DMG，以及使用 gzip、bzip2、xz、Zstandard、LZ4、Brotli 等压缩的 tar。读取 RAR 1.5 至 7、Debian 软件包、RPM、LHA、UDF 和 XAR，Windows 的 WIM 和 ESD 映像，MSI 安装程序及其修补程序、转换和合并模块，NSIS 安装程序，CHM 帮助文件，虚拟磁盘（VHD、VHDX、VMDK、QCOW2、VDI）以及其中的磁盘和文件系统（GPT、MBR、FAT、NTFS、ext、HFS+、APFS）。分卷压缩包和自解压压缩包可以从任意分卷打开。BeeZip 自行读取所有这些格式，不运行任何其他程序。

默认安全

试图跳出解压缩目标文件夹的路径会被拒绝；取消任务时，写入了一部分的文件会被删除；你下载的文件在解压缩后会保留 Windows 的 Web 标记；可由你更改的限制会阻止膨胀得不成比例的压缩包。

使用你的语言

应用、文件资源管理器的菜单和预览窗格会跟随 Windows 的显示语言，或你在“设置”中选择的语言：英语、保加利亚语、中文（简体和繁体）、克罗地亚语、捷克语、丹麦语、荷兰语、爱沙尼亚语、芬兰语、法语、德语、希腊语、匈牙利语、意大利语、日语、韩语、拉脱维亚语、立陶宛语、挪威语、波兰语、葡萄牙语（巴西和葡萄牙）、罗马尼亚语、俄语、塞尔维亚语、斯洛伐克语、斯洛文尼亚语、西班牙语、瑞典语、泰语、土耳其语和乌克兰语。命令行仍使用英语。

适用于命令行和 AI 助手

`beezip` 可在任何终端中使用：列出、解压缩、创建、测试和转换，并为脚本提供 JSON 输出。`beezip mcp` 为 Claude 等 AI 助手提供相同的命令，并且只写入你允许的文件夹。

BeeZip 是开源软件，采用 MIT 或 Apache 2.0 许可证。

## Features

1. 从文件资源管理器的右键菜单解压缩和压缩，适用于 Windows 10 和 11
2. 智能“解压缩到此处”：压缩包中有多个项时，为每个压缩包创建一个文件夹
3. 打开 zip、7z、RAR、tar、ISO、CAB、MSI、WIM、ESD、DMG、虚拟磁盘等数十种格式
4. 创建带加密的 .bhive、zip 和 7z，以及使用 gzip、xz、Zstandard 等压缩的 tar
5. 带有选项卡、文件夹树和预览的桌面应用，百万个条目也能即时列出
6. 编辑 .bhive、zip、7z 和 tar 压缩包：就地添加、删除和重命名条目
7. 将条目拖到文件资源管理器中，或在其应用中打开条目并将更改放回压缩包
8. 可在任何终端中使用的 `beezip` 命令行，为脚本提供 JSON 输出
9. 面向 AI 助手的 MCP 服务器，仅限于你允许的文件夹
10. 默认安全：拒绝越界路径，保留 Web 标记，清理已取消的任务
11. 浅色和深色主题、命令面板，每个对话框都有“复制为 CLI”
12. 开源，无广告、无帐户、不收集数据
13. 使用密码、公钥、证书或此电脑的 TPM 加密 .bhive，并为其签名
14. 可修补已损坏 .bhive 的恢复数据，每次编辑都保留一个版本
15. 在文件资源管理器的预览窗格中查看压缩包中的内容
16. 将压缩包作为任何程序都能使用的文件夹打开
17. 提供 33 种语言，跟随 Windows 的显示语言或你在“设置”中的选择

## SearchTerms

- zip
- 7z
- rar
- 解压
- 解压缩
- 压缩
- 压缩包

## ReleaseNotes

BeeZip 1.0.1。现在，即使某个分卷缺失或不完整，也能打开分卷的 .bhive：BeeZip 会指出是哪个分卷，并解压缩所有在其中没有数据的文件。如果 .bhive 的末尾缺失，“打开剩余部分”会显示仍然存在的文件。“命令”按钮现在显示命令提示符图标，而不是 Mac 按键。

## AdditionalLicenseTerms

BeeZip 是开源软件，根据 MIT 许可证或 Apache 许可证 2.0 授权，由你选择。源代码和许可证文本：https://github.com/JoshClose/BeeZip
