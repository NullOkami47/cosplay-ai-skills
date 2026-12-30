# Cosplay 修圖室 · Cosplay AI Skills

**6 個技能，49 份繁體中文修圖配方。** 在 Antigravity 或 Codex 裡附上照片、選擇技能，也可以用離線選單製作提示詞，貼到 GPT Image 或其他支援參考圖的編輯模型。

[下載 ZIP](https://github.com/NullOkami47/cosplay-ai-skills/archive/refs/heads/main.zip) · [完整配方索引](使用指南.md) · [安裝技能](#安裝技能) · [局部回貼](#局部回貼)

## 開拓者「穹」｜星軌躍遷

這個文字範例適合肩上架著球棒的直幅人像。先向左右補景，再把列車放在左後方，讓軌道弧線接上球棒的斜線。棒端的金光只照亮附近的髮束和金屬，眼睛前方保持乾淨。

**在 Antigravity 試用**　附上自己的持棒照片，輸入以下指令。

```text
/cosplay-photo-effects 用 E06「星軌躍遷」重現星際月台。
將照片左右延展成 3:2 橫幅，主角略偏右。保留五官、髮型、服裝和握棒動作。
以深藍月台取代展場，左後方有一列亮著琥珀色窗燈的星際列車。
沿黑金球棒的凹槽引出金白光，從棒端散出稀疏碎光，彎成兩條通往列車的細軌。
保留棒身與手指的遮擋。光線避開臉，銀灰髮梢只留一圈冷藍輪廓光。
```

**在 Codex 試用**　把第一行的 `/cosplay-photo-effects` 換成 `$cosplay-photo-effects`。若只想替原場地加光軌，可以直接用 [E06 的局部特效配方](cosplay-photo-effects/references/presets.md#e06--開拓者--星軌躍遷)，略過換景及擴圖。

## 選一個技能

點選技能名稱可查看完整提示詞、選區建議及驗收步驟。

| 技能 | 配方數 | 適合處理 |
| --- | ---: | --- |
| [人像功能](cosplay-portrait-retouch/references/presets.md) | 9 | 自然精修、厚塗、服裝遷移、假髮與披風飄動 |
| [畫面調整](cosplay-frame-edit/references/presets.md) | 14 | 移除路人、保留場地、換背景、擴圖、打光和景深 |
| [圖像合成](cosplay-image-composite/references/presets.md) | 14 | 提取髮型、道具寫實化、溶圖打光、竹林置景和展示台 |
| [圖像放大](cosplay-image-upscale/references/presets.md) | 2 | 清理壓縮痕跡、放大細節及核對實際尺寸 |
| [基礎功能](cosplay-basic-edit/references/presets.md) | 4 | 白平衡、曝光、調色、遮罩回貼與接縫修補 |
| [一鍵特效](cosplay-photo-effects/references/presets.md) | 6 | 光軌、粒子、薄霧、落葉、雨絲和星軌躍遷 |

## 離線提示詞選單

1. [下載套件](https://github.com/NullOkami47/cosplay-ai-skills/archive/refs/heads/main.zip) 並解壓，使用瀏覽器開啟 `index.html`。GitHub 上的 HTML 檔案頁會顯示原始碼。
2. 搜尋「開拓者」或「E06」，把範例位置、風向或道具改成照片中的實際內容。
3. 在「通用」「Codex」「Antigravity」之間切換，複製文字，按素材次序附圖。

網頁可離線使用，不會上傳照片。圖像修改由你選用的模型執行。若所在環境不支援編輯圖片，技能會提供提示詞、素材順序與選區建議。

## 安裝技能

### Windows PowerShell

在解壓後、包含 `Install-Skills.ps1` 的資料夾開啟 PowerShell，依使用環境選一行執行。

```powershell
.\Install-Skills.ps1 -Target Antigravity
.\Install-Skills.ps1 -Target Codex
```

[安裝腳本](Install-Skills.ps1) 只複製六個技能所需的 19 個檔案。可加上 `-WhatIf` 預覽目的地。相同檔案會略過，若有內容不同的同名檔案，腳本會在寫入前停下。已安裝較早版本時先比較差異，避免同一技能分散在多個目錄。

### 手動安裝

將六個 `cosplay-*` 資料夾直接放在下列其中一個位置，保留各自的 `SKILL.md` 和子目錄。以 Antigravity 為例，安裝後應能找到 `~/.gemini/config/skills/cosplay-photo-effects/SKILL.md`。

| 使用範圍 | 目錄 | 呼叫方式 |
| --- | --- | --- |
| [Antigravity 個人技能](https://antigravity.google/docs/skills/) | `~/.gemini/config/skills/` | `/cosplay-photo-effects` |
| [Codex 個人技能](https://learn.chatgpt.com/docs/build-skills) | `~/.agents/skills/` | `$cosplay-photo-effects` |
| 只在目前專案使用 | 專案根目錄下的 `.agents/skills/` | 依使用工具選擇前綴 |

在新對話中輸入技能名稱。Antigravity CLI 已在執行時可用 `/skills reload` 重新載入，再用 `/skills` 查看清單。

## 局部回貼

如果模型只修好了鼻樑反光，卻同時改畫了眼妝或徽章，可用離線的 `mask.html` 只取回滿意的區域。

1. 將原照放在底層，AI 修圖放在上層。先用半透明預覽對齊眼角和衣領。
2. 用「刷出修圖」露出要保留的修改，用「還原原照」收回越界部分。
3. 匯出合成 PNG 或黑白遮罩。匯出合成圖時，工具會重新讀取 PNG，核對遮罩為黑的區域是否和瀏覽器解碼後的原照一致。

適合一般 sRGB 照片。RAW、16 位元、廣色域或需保留完整中繼資料的工作，建議使用相應的專業圖層編輯器。生成式編輯可能改動五官、字樣和道具，交付前請放大檢查。
