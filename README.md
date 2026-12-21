# 🎮 LangForge

**AI-Powered Game Screenshot Translation Tool for Windows (Linux / macOS experimental)**

Capture your game screen · AI translates the text · Result overlays directly on the image  
Play any foreign-language game. Read everything. No interruptions.

[![Version](https://img.shields.io/badge/Version-V1.5.20-blue?style=flat-square)](https://github.com/toyakyo/LangForge/releases) [![Platform](https://img.shields.io/badge/Platform-Windows%20%7C%20Linux%20%7C%20macOS-0078D6?style=flat-square&logo=windows)](https://github.com/toyakyo/LangForge) [![Open Source](https://img.shields.io/badge/Open%20Source-GitHub-333?style=flat-square&logo=github)](https://github.com/toyakyo/LangForge) [![Ko-fi](https://img.shields.io/badge/Support-Ko--fi-ff5f5f?style=flat-square&logo=ko-fi)](https://ko-fi.com/toyakyo) [![Patreon](https://img.shields.io/badge/Support-Patreon-orange?style=flat-square&logo=patreon)](https://www.patreon.com/cw/LangForge)

[📥 Download](https://goonsoft.tw2.nde.tw/tutorial/tutorial.php#download) • [📖 Documentation](https://goonsoft.tw2.nde.tw/tutorial/tutorial.php) • [💬 Community](https://www.facebook.com/groups/2150940378645437) • [☕ Ko-fi](https://ko-fi.com/toyakyo) • [💜 Patreon](https://www.patreon.com/cw/LangForge)

---

## 🌟 What is LangForge?

LangForge is an open-source AI-assisted game translation tool for Windows (with experimental Linux and macOS builds). It automatically detects your game window, captures the screen, and translates on-screen foreign text using your choice of AI engine — overlaying the result directly on the screenshot, positioned where the original text was.

Designed for players who want to enjoy Japanese, Korean, or any foreign-language game without switching windows or pausing to look things up.

> ⚠️ LangForge is under active development. Features and UI may change between versions.

---

## 🔥 Two Translation Modes

### 🦙 OLLAMA Local Engine — Full Offline AI

Runs entirely on your own machine. No internet after setup, no API costs, no data leaves your device.  
Requires installing [OLLAMA](https://ollama.com) and a vision-capable model (e.g. `llava`). A dedicated GPU is recommended.  
**→ Best for: privacy-focused users with decent hardware.**

### ☁️ Cloud Engines — Best Translation Quality

Supports **10 mainstream AI engines** including Gemini, Groq, Mistral (free tiers available) and OpenAI, Claude, Grok, HuggingFace, Together AI, Cerebras, NVIDIA NIM.  
LangForge automatically rotates engines when a free quota runs out — keeping translation running uninterrupted.  
**→ Best for: users who want the highest translation accuracy.**

---

## ✨ Features

| Feature | Description |
| --- | --- |
| 🖼️ **Overlay Translation** | Translated text positioned directly on the game screenshot |
| 🌐 **Multi-Language Output** | Japanese, English, Korean, French, German, Spanish, Italian, Portuguese, Russian, and more |
| 📐 **Horizontal / Vertical Layout** | Supports both Western (L→R) and Japanese-style (top→bottom, R→L) text direction |
| 🔤 **Auto Font Matching** | Overlay font auto-selected based on target language (JP, KR, RU, etc.) |
| 📋 **AI Walkthrough Analysis** | 3–5 actionable hints based on the current game screen |
| ⚡ **Auto-Capture** | Detects scene stability and triggers translation automatically |
| ⌨️ **Global Hotkeys** | Trigger translation or walkthrough without leaving your game |
| 🎬 **Session Recording** | Records your play session with playback and live delay mode |
| 🗂️ **Translation History** | SQLite-backed records with screenshot, organized by game and platform |
| 🔐 **Encrypted API Keys** | Keys encrypted with your machine ID (XOR + base64) before saving locally |
| 🖱️ **Click-to-Select Window** | Click directly on your game window to set it as target |
| 📟 **Simple Mode (Tab 7)** | Streamlined local-engine interface — pick your OLLAMA model and translate instantly |
| 🌗 **Dark / Light Theme** | Toggle UI theme from the View menu |
| 🌍 **Bilingual UI** | Supports 繁體中文 and English, toggle anytime from the menu |
| 🔄 **Auto Engine Rotation** | Automatically switches to the next available engine when free quota runs out |
| 📊 **Quota Dashboard** | Real-time view of today's usage per model, with RPM and RPD tracking |
| 🛠️ **Platform Editor** | Add, rename, or remove game platforms and emulators directly in the UI |
| 🔀 **One-Click Mode Switch** | Toggle between Advanced and Simple Mode instantly from the menu bar |

---

## 🚀 Getting Started

### Option A — Cloud Engine (Best Quality, Free)

1. Get a free **Gemini API Key** from [aistudio.google.com](https://aistudio.google.com/apikey) (Google account required, no credit card)
2. Run LangForge, select **☁ Cloud Engine → Gemini**
3. Paste your key and start translating

> For maximum free quota, also set up [Groq](https://console.groq.com/keys), [Mistral](https://console.mistral.ai/), [Together AI](https://api.together.xyz/settings/api-keys) and [Cerebras](https://cloud.cerebras.ai/) — LangForge rotates them automatically.

### Option B — Fully Offline (OLLAMA)

1. Install [OLLAMA](https://ollama.com)
2. Run `ollama pull llava` to download a vision model
3. Start with `ollama serve`
4. In LangForge, select **🦙 Local Engine (OLLAMA)**

> **New in V1.5.19:** The in-app **Install OLLAMA** and **Download Default Model** buttons now show what will be installed/downloaded and ask for confirmation first, show the real `ollama pull` progress, verify the model with OLLAMA when finished, and report errors (network, disk space, OLLAMA not running) clearly. OLLAMA and the models are third-party software/content with their own terms; model files are downloaded by OLLAMA, not by LangForge.

> **New in V1.5:** Use **Simple Mode (Tab 7)** for a streamlined OLLAMA experience — no API key, minimal setup.

### Option C — Linux / macOS (Experimental)

1. Download the Linux (Ubuntu 22.04+, X11) or macOS (Apple Silicon) archive from the [download page](https://goonsoft.tw2.nde.tw/tutorial/tutorial.php#download)
2. Extract it: `tar -xzf LangForge_<version>_<linux|macos>.tar.gz`
3. Linux: `sudo apt install fonts-noto-cjk`, then `chmod +x LangForge && ./LangForge`
4. macOS: `xattr -cr LangForge && chmod +x LangForge && ./LangForge`, and allow **Screen Recording** for your terminal in System Settings

> Experimental builds capture the **whole primary screen** (no window-title capture and no global hotkeys). Cloud engines and OLLAMA work as on Windows. See the [tutorial](https://goonsoft.tw2.nde.tw/tutorial/tutorial.php#unix) for details.

### Option D — Running from Source

```bash
git clone https://github.com/toyakyo/LangForge.git
cd LangForge
pip install -r requirements.txt
python main.py
```

---

## 📋 Supported AI Engines

| Engine | Recommended Model | Free Daily Quota | Notes |
| --- | --- | --- | --- |
| **Gemini** | gemini-3-flash | 500 RPD | New-gen Flash, recommended |
| **Gemini** | gemini-2.5-flash | 20 RPD | Stable, strong vision |
| **Groq** | qwen/qwen3.6-27b | 1,000 RPD | Multimodal, fast |
| **Mistral** | mistral-small-latest | 500 RPD | Vision support |
| **HuggingFace** | Llama-3.2-11B-Vision | Free tier | Open-source vision models |
| **Together AI** | Llama-Vision-Free | Unlimited (free) | Permanently free vision model |
| **Cerebras** | gemma-4-31b | ~2,100 RPD | 1,800+ tok/s, ultra fast |
| **NVIDIA NIM** | llama-3.2-11b-vision | Free credits | Enterprise-grade inference |
| **OpenAI** | gpt-4.1-mini / gpt-4.1 / gpt-4o | Paid | Most stable quality |
| **Claude** | Haiku / Sonnet / Opus | Paid | Strong semantic understanding |
| **Grok** | grok-2-vision-1212 / grok-4 | Paid | xAI flagship multimodal |
| **🦙 OLLAMA** | Any vision model | Unlimited (local) | Fully offline, no API key |

> ⚠️ Free quota numbers are subject to change. Check each provider's official announcements for the latest limits.

---

## 🔐 Security & Transparency

LangForge is verified using **Microsoft Process Monitor (Sysinternals)**.

The application makes **only the API calls required for translation** — to the AI engine you have selected. No data is sent to any developer-controlled server.

- ✅ API Keys stored locally in `langforge/config/configs.json`, encrypted with your machine ID
- ✅ No upload of screenshots or personal data
- ✅ No connection to developer servers
- ✅ No remote license verification
- ✅ SHA256 checksum published for every release
- ✅ Full source code available for inspection

**File Integrity Verification**

| Release | File | SHA256 |
| --- | --- | --- |
| V1.5.20 (Windows) | `LangForge.exe` | `F008F30BB7F8A5255E2F4236BFA133832C56E1262F7749886C17EE9528E018D6` |
| V1.5.20 (Linux, experimental) | `LangForge_V1.5.20_linux.tar.gz` | `EE62A7911181D1A9159C7C8AA0AD8088E5DD1727B4B1FAB165CBFBCDC2839E3B` |
| V1.5.20 (macOS, experimental) | `LangForge_V1.5.20_macos.tar.gz` | `1074E868EB0E9A0809E22FB42DC807232B363DABFC0EC551121555459634F3F8` |
| V1.5.19 (Windows) | `LangForge.exe` | `B1C6328C739173626E27FB3BC620E7DBE8741FB2B46750A03189D8AE09F43798` |
| V1.5.18 (Windows) | `LangForge.exe` | `0EEF1F73CF69909E17DE876AAA235D5A3CFB6CA5091482FECA10278E7DABDB0D` |
| V1.5.1 | `LangForge.exe` | `EFE1E645BF88CB359B0D48BD4E29DDDABF157FABCC433D3AF5C359B123B6B793` |
| V1.5 | `LangForge.exe` | `AC62B71FADE75FD6E06DFA228E9E2E1759ACD65252E14A9A80BD52BB96FEA083` |
| V1.1.1 | `LangForge.exe` | `1E9DF0E89E91E9D799E56049E7F5FBA5D08C36E6706F4140F38E38413697FE80` |

```powershell
# Verify in PowerShell
Get-FileHash .\LangForge.exe -Algorithm SHA256
```

> If the hash does not match, do **not** run the file. Re-download from the official page. SHA256 values for the Linux / macOS archives are listed on the download page.

---

## 📜 License & Third-Party Licenses

LangForge is free software released under the [GNU General Public License v3.0](LICENSE). It bundles third-party open-source components (MIT, BSD, Apache-2.0, PSF, MPL-2.0 and others). Their copyright notices and license texts are in [THIRD-PARTY-LICENSES.md](THIRD-PARTY-LICENSES.md) and are also available in the app: **Help → About → Third-Party Licenses**.

---

## 🛠️ Requirements

| Item | Requirement |
| --- | --- |
| OS | Windows 10 / 11 (64-bit recommended). Linux (Ubuntu, X11) and macOS (Apple Silicon) builds are experimental: full-screen capture only, no window-title capture or global hotkeys |
| Network | Required for cloud engines; OLLAMA works offline |
| API Key | Required for cloud engines; not required for OLLAMA |
| Storage | 1GB+ recommended (translation history and session recordings accumulate locally) |
| GPU (OLLAMA) | NVIDIA GPU with 4GB+ VRAM recommended for local inference |
| OLLAMA | Optional — install from [ollama.com](https://ollama.com) for local engine |

---

## 📁 Project Structure

```
LangForge_Community/
├── main.py                       # Entry point
├── requirements.txt              # Python dependencies
├── favicon.ico                   # App icon
└── langforge/
    ├── core/langforge.py         # Main application
    ├── asset/data/               # platforms.json, emulators.json
    ├── asset/icons/              # App icons
    ├── config/configs.json       # User config (auto-generated, API keys encrypted)
    └── translation_logs/         # SQLite DB + screenshots (auto-generated)
```

---

## 🗺️ Roadmap

- [x] Cloud engine support (Gemini, Groq, Mistral, OpenAI, Claude, Grok)
- [x] HuggingFace / Together AI / Cerebras / NVIDIA NIM engines
- [x] OLLAMA local engine
- [x] ~~Local OCR + Google Translate mode~~ (removed in V1.5.14)
- [x] Simple Mode (Tab 7) — streamlined local-engine interface
- [x] Session recording & playback with live delay mode
- [x] AI walkthrough analysis
- [x] Auto-capture with scene stability detection
- [x] Encrypted API key storage
- [x] Bilingual UI (繁中 / English)
- [x] Dark / Light theme toggle
- [x] Platform editor
- [x] One-click Advanced / Simple Mode switch
- [ ] Multi-language UI (beyond zh/en)
- [ ] macOS / Linux support (planned)

---

## 💜 Support the Project

LangForge is built by a solo developer in spare time. If it's helped you enjoy a game you couldn't read before — your support means a lot.

| Platform | Link | Type |
| --- | --- | --- |
| ☕ Ko-fi | [ko-fi.com/toyakyo](https://ko-fi.com/toyakyo) | One-time or monthly |
| 💜 Patreon | [patreon.com/cw/LangForge](https://www.patreon.com/cw/LangForge) | $1–3 / month |
| 💬 FB Community | [LangForge Official Community](https://www.facebook.com/groups/2150940378645437) | Free to join |

---

## 📬 Links

| | |
| --- | --- |
| 🌐 Official Docs | https://goonsoft.tw2.nde.tw/tutorial/tutorial.php |
| 📥 Download | https://goonsoft.tw2.nde.tw/tutorial/tutorial.php#download |
| 💬 FB Community | https://www.facebook.com/groups/2150940378645437 |
| ☕ Ko-fi | https://ko-fi.com/toyakyo |
| 💜 Patreon | https://www.patreon.com/cw/LangForge |

---

## ⚠️ Disclaimer

LangForge is provided as-is during active development and may not be fully stable. Use at your own risk.  
API usage costs (if any) are the responsibility of the user based on their chosen AI engine provider.  
Translation results are AI-generated and may not always be accurate.

---

*Copyright © 2026 GoOnSoft. Licensed under GPL-3.0.*  
*Built with ❤️ by Toya Kyo — Solo Developer from Taiwan 🇹🇼*
