<!--
BeeZip's Microsoft Store listing in Traditional Chinese (zh-Hant), translated by Claude (AI) from listing/en.md.
packaging/store/listing.md says where each field goes in Partner Center. Each `## Field` is
Partner Center's name for it in its listing CSV. Keep each paragraph on one line, as Partner
Center takes plain text. Limits: ShortDescription 1,000 characters, Description 10,000, each
Feature 200, up to 7 SearchTerms, ReleaseNotes 1,500.
-->
# BeeZip in the Microsoft Store: 繁體中文

## ShortDescription

透過檔案總管的右鍵功能表或快速的桌面應用程式，開啟、解壓縮及建立壓縮檔：zip、7z、RAR、tar、ISO、CAB、MSI、WIM、虛擬磁碟等數十種格式，以及 BeeZip 自己的 .bhive 格式，並支援加密、簽章和復原資料。提供 33 種語言。隨附 `beezip` 命令列，以及供 AI 助理使用的 MCP 伺服器。

## Description

BeeZip 是適用於 Windows 的壓縮檔管理員，可在搭載 Intel、AMD 或 ARM 處理器的電腦上執行。在檔案總管中以滑鼠右鍵按一下檔案，即可解壓縮或壓縮它們；也可以在 BeeZip 自己的視窗中開啟壓縮檔，查看其中的內容，並加以預覽、解壓縮、編輯及轉換。

檔案總管的右鍵功能表，適用於 Windows 10 和 11

以 BeeZip 開啟、以資料夾開啟、解壓縮到這裡、解壓縮到「a\」、解壓縮到…、測試壓縮檔、新增至「a.zip」、新增至「a.bhive」、新增至「a.7z」、新增至「a.tar.zst」及壓縮至…，可用於一個或多個檔案和資料夾；對於以資料夾開啟的壓縮檔，還可使用「關閉」。「解壓縮到這裡」很聰明：包含多個項目的壓縮檔會解壓縮到以其命名的資料夾中。每個工作都有一個小視窗，顯示其進度、在需要時詢問密碼，並讓您決定如何處理已存在的檔案。您可以在「設定」中選擇要顯示哪些項目。開啟檔案總管的預覽窗格後，選取壓縮檔即可查看其中的內容。

適用於大型壓縮檔的桌面應用程式

每個壓縮檔一個索引標籤，具有資料夾樹狀結構、項目清單，以及文字、十六進位或影像的預覽。一百萬個項目也能立即列出，毫無停頓。解壓縮全部或所選的項目、將項目拖曳到檔案總管、在其應用程式中開啟項目並將變更放回。就地編輯 zip、7z、tar、cpio 和 ar 壓縮檔，並從磁碟上的資料夾更新壓縮檔：新的檔案和變更過的檔案會放入其中。測試、資訊、轉換和效能測試。淺色和深色佈景主題。將壓縮檔以資料夾開啟，讓任何程式都能使用，並在關閉時將您的變更放回其中。

BeeZip 自己的格式：.bhive

.bhive 可以加密（包括名稱在內），並可使用任意數量的解除鎖定方式：密碼、48 位數的復原金鑰、其他人的公開金鑰、憑證，或保存在這部電腦 TPM 中的金鑰。它可以簽署，以顯示是誰製作的。它可以附帶能修補損毀的復原資料。新增內容時只會寫入您新增的部分，且每次編輯都會保留為一個版本。每個檔案都有 SHA-256，壓縮檔中已有的檔案只會儲存一次。

格式

可讀取和寫入 .bhive、zip（使用 AES-256）、7z（使用可隱藏名稱的 AES-256）、tar、cpio、ar、CAB、ISO 9660、squashfs 和 DMG，以及使用 gzip、bzip2、xz、Zstandard、LZ4、Brotli 等壓縮的 tar。可讀取 RAR 1.5 至 7、Debian 套件、RPM、LHA、UDF 和 XAR、Windows 的 WIM 和 ESD 映像檔、MSI 安裝程式及其修補程式、轉換和合併模組、NSIS 安裝程式、CHM 說明檔、虛擬磁碟（VHD、VHDX、VMDK、QCOW2、VDI），以及其中的磁碟和檔案系統（GPT、MBR、FAT、NTFS、ext、HFS+、APFS）。分割壓縮檔和自解壓縮檔可從任一部分開啟。BeeZip 會自行讀取上述所有格式，不會執行任何其他程式。

預設就很謹慎

試圖跳出解壓縮目的地資料夾的路徑會遭到拒絕，取消工作時會移除寫入到一半的檔案，您下載的檔案在解壓縮後會保留 Windows 的網路標記 (Mark of the Web)，而您可以變更的限制會阻止過度膨脹的壓縮檔。

使用您的語言

應用程式、檔案總管的功能表及預覽窗格會依循 Windows 的顯示語言，或您在「設定」中選擇的語言：英文、保加利亞文、中文（簡體和繁體）、克羅埃西亞文、捷克文、丹麥文、荷蘭文、愛沙尼亞文、芬蘭文、法文、德文、希臘文、匈牙利文、義大利文、日文、韓文、拉脫維亞文、立陶宛文、挪威文、波蘭文、葡萄牙文（巴西和葡萄牙）、羅馬尼亞文、俄文、塞爾維亞文、斯洛伐克文、斯洛維尼亞文、西班牙文、瑞典文、泰文、土耳其文和烏克蘭文。命令列維持英文。

適用於命令列和 AI 助理

`beezip` 可在任何終端機中使用：列出、解壓縮、建立、測試和轉換，並提供適用於指令碼的 JSON 輸出。`beezip mcp` 會將相同的命令提供給 Claude 等 AI 助理，且只會寫入您允許的資料夾。

BeeZip 是開放原始碼軟體，採用 MIT 或 Apache 2.0 授權。

## Features

1. 從檔案總管的右鍵功能表解壓縮和壓縮，適用於 Windows 10 和 11
2. 聰明的「解壓縮到這裡」：壓縮檔包含多個項目時，每個壓縮檔各解壓縮到一個資料夾
3. 可開啟 zip、7z、RAR、tar、ISO、CAB、MSI、WIM、ESD、DMG、虛擬磁碟等數十種格式
4. 可建立加密的 .bhive、zip 和 7z，以及使用 gzip、xz、Zstandard 等壓縮的 tar
5. 桌面應用程式具備索引標籤、資料夾樹狀結構和預覽，一百萬個項目也能毫無停頓地列出
6. 編輯 .bhive、zip、7z 和 tar 壓縮檔：就地新增、刪除和重新命名項目
7. 將項目拖曳到檔案總管，或在其應用程式中開啟項目並將變更放回
8. 可在任何終端機中使用 `beezip` 命令列，並提供適用於指令碼的 JSON 輸出
9. 供 AI 助理使用的 MCP 伺服器，僅限於您允許的資料夾
10. 預設即安全：拒絕跳出目的地的路徑、保留網路標記、清除已取消的工作
11. 淺色和深色佈景主題、命令選擇區，以及每個對話方塊上的「複製為 CLI 命令」
12. 開放原始碼，沒有廣告、不需要帳戶，也不收集任何資料
13. 使用密碼、公開金鑰、憑證或這部電腦的 TPM 加密 .bhive，並加以簽署
14. 可修補損毀 .bhive 的復原資料，且每次編輯都會保留一個版本
15. 在檔案總管的預覽窗格中查看壓縮檔的內容
16. 將壓縮檔以資料夾開啟，讓任何程式都能使用
17. 提供 33 種語言，依循 Windows 的顯示語言或您在「設定」中的選擇

## SearchTerms

- zip
- 7z
- rar
- 壓縮檔
- 解壓縮
- 壓縮
- 解壓

## ReleaseNotes

BeeZip 1.0.1。現在，即使某個分割檔遺失或不完整，也能開啟分割的 .bhive：BeeZip 會指出是哪個分割檔，並解壓縮所有在其中沒有資料的檔案。如果 .bhive 的結尾遺失，「開啟剩餘部分」會顯示仍然存在的檔案。「命令」按鈕現在顯示命令提示字元圖示，而不是 Mac 按鍵。

## AdditionalLicenseTerms

BeeZip 是開放原始碼軟體，依據 MIT 授權條款或 Apache 授權條款 2.0 授權，由您選擇。原始程式碼和授權條款文字：https://github.com/JoshClose/BeeZip
