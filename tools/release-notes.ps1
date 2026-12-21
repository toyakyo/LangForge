# Writes the Markdown body of a GitHub release: the CHANGELOG entries since the previous release,
# which file to download, and the SHA-256 of each asset. Used by .github/workflows/release.yml.
param(
    [Parameter(Mandatory)][string]$Version,
    [string]$Previous = '',
    [Parameter(Mandatory)][string[]]$Assets,
    [Parameter(Mandatory)][string]$OutFile
)
$ErrorActionPreference = 'Stop'

$changes = [System.Collections.Generic.List[string]]::new()
$take = $false
foreach ($line in Get-Content (Join-Path $PSScriptRoot '..' 'CHANGELOG.md') -Encoding utf8) {
    if ($line -match '^## (\d+\.\d+\.\d+)') {
        $entry = [version]$Matches[1]
        # Without a previous release only this version's entry is used.
        $take = $entry -le [version]$Version -and ($(if ($Previous) { $entry -gt [version]$Previous } else { $entry -eq [version]$Version }))
        if ($take) { $changes.Add("#### $($Matches[1])") }
        continue
    }
    if ($take -and $line.Trim()) { $changes.Add($line) }
}
if ($changes.Count -eq 0) { throw "CHANGELOG.md has no entry for $Version" }

$body = [System.Collections.Generic.List[string]]::new()
$body.Add("AI 遊戲截圖翻譯工具：擷取遊戲畫面，翻譯結果直接疊在圖上。支援多種雲端引擎與本地 OLLAMA，介面有繁體中文與 English。")
$body.Add("")
$body.Add("### 下載哪一個")
$body.Add("依作業系統選一個檔案，解壓縮後直接執行，不需另外安裝 Python 或其他執行環境。")
$body.Add("- **Windows 10／11（x64）**：``LangForge-$Version-win-x64.zip``，執行 ``LangForge.exe``。")
$body.Add("- **Linux（Ubuntu 22.04 以上，X11，x64）**：``LangForge-$Version-linux-x64.tar.gz``。中文字型需 ``sudo apt install fonts-noto-cjk``。")
$body.Add("- **macOS（Apple Silicon）**：``LangForge-$Version-macos-arm64.tar.gz``。解壓縮後執行 ``xattr -cr LangForge``，並允許終端機的「螢幕錄製」權限。")
$body.Add("")
$body.Add("### 使用須知")
$body.Add("- 雲端引擎需要自備 API Key；本地引擎需另外安裝 [OLLAMA](https://ollama.com)。")
$body.Add("- Linux／macOS 版擷取整個主螢幕，沒有視窗標題擷取與全域快捷鍵。")
$body.Add("- 目前沒有程式碼簽章，Windows SmartScreen 或 macOS 可能會顯示警告。")
$body.Add("- 以 GPL-3.0 授權。遇到問題歡迎到 [Issues](https://github.com/toyakyo/LangForge/issues) 回報。")
$body.Add("")
$body.Add("### 更新內容")
$body.AddRange($changes)
$body.Add("")
$body.Add("### SHA-256")
foreach ($asset in $Assets) {
    $body.Add("``$(Split-Path $asset -Leaf)``")
    $body.Add("``$((Get-FileHash $asset -Algorithm SHA256).Hash)``")
    $body.Add("")
}
Set-Content -Path $OutFile -Value $body -Encoding utf8
