[![Manual / 操作マニュアル PDF](https://img.shields.io/badge/PDF-Manual%20%2F%20操作マニュアル-087c86)](https://furuyan1234.github.io/ai-voice-comic-maker/downloads/short-movie-manual.pdf) [![API setup / API設定 PDF](https://img.shields.io/badge/PDF-API%20setup%20%2F%20API設定-087c86)](https://furuyan1234.github.io/ai-voice-comic-maker/downloads/short-movie-api-guide.pdf)

OpenAI comic analysis and script revision now offers **GPT-6.2 Sol** and **GPT-6.2 Astra**. The initial selection is **GPT-6 Luna**. / OpenAIによる漫画の解析・台本の校正に **GPT-6.2 Sol** と **GPT-6.2 Astra** を追加しました。初期選択は **GPT-6 Luna** です。

Standard input / output per million tokens: GPT-6 Luna $0.10 / $0.50, GPT-6.2 Sol $2 / $10, GPT-6.2 Astra $8 / $40 (November 18, 2026). / 100万トークン当たりの通常入力／出力単価はGPT-6 Luna $0.10／$0.50、GPT-6.2 Sol $2／$10、GPT-6.2 Astra $8／$40です（2026年11月18日確認）。

[![Read the application manual PDF / 操作マニュアルPDFを読む](docs/assets/manual-pdf-banner.png)](https://furuyan1234.github.io/ai-voice-comic-maker/downloads/short-movie-manual.pdf)

Operation guide / 操作ガイド: Open the PDF to review the application workflow and controls. / PDFで制作の流れと操作方法を確認できます。

Read the Japanese A4 guides from the app header; each opens in a separate tab and can be saved from the PDF viewer. / アプリ上部から日本語A4の操作・API設定ガイドを別タブで開き、PDFビューアーで保存できます。

<p align="center">

**Gemini model route / Geminiモデル候補**: `gemini-helium` → `gemini-3.6-flash` → `gemini-3.5-flash-lite` → `gemini-3.1-flash-lite`. Explicit stable IDs avoid the December 1, 2026 redirects; image-generation models keep their dedicated routes. / 2026年12月1日の旧モデル自動転送に依存しないよう、現行GAモデルを明示します。画像生成は専用のモデル経路を使います。

Pronunciation assistance uses `gemini-3.5-flash-lite` → `gemini-3.1-flash-lite`. / 発音補助は `gemini-3.5-flash-lite` → `gemini-3.1-flash-lite` の順です。
  <img src="https://img.shields.io/badge/version-2.0.5-blue.svg" alt="Version">
  <img src="https://img.shields.io/badge/license-FURU%20Terms-blue.svg" alt="License">
  <img src="https://img.shields.io/badge/Remotion-4.0-blue.svg" alt="Remotion">
  <img src="https://img.shields.io/badge/AI-Gemini%20%2F%20OpenAI-orange.svg" alt="AI">
  <img src="https://img.shields.io/badge/Audio-VOICEVOX%20%2F%20Supertonic%203-brightgreen.svg" alt="VOICEVOX / Supertonic 3">
</p>

# AI Voice Comic Maker / AI音声コミックメーカー

[Release notes / 更新内容](docs/releases/v2.0.5.md)

[![Download the Windows local app ZIP / Windows用ローカルアプリZIPをダウンロード](docs/assets/local-download-banner.png)](https://github.com/FURUYAN1234/ai-voice-comic-maker/archive/refs/heads/master.zip)

**Local app ZIP / ローカルアプリZIP:** Download and extract the entire ZIP, then double-click `start_ai-voice-comic-maker.bat` on Windows. The launcher prepares Node.js, MCP, the MP4 rendering browser, VOICEVOX Engine and Supertonic 3 as needed. Internet access and the selected provider's API key are required for AI API features; API charges are separate. / ZIP全体をダウンロードしてすべて展開し、Windowsで `start_ai-voice-comic-maker.bat` をダブルクリックします。初回はバッチがNode.jsとMCP、MP4書き出し用ブラウザー、VOICEVOX Engine、Supertonic 3を必要に応じて準備します。AIのAPI機能にはインターネット接続と利用する事業者のAPIキーが必要で、API利用料金は別途かかります。

GitHub Pages displays the interface. To generate speech and export MP4 files, launch the Windows copy with `start_ai-voice-comic-maker.bat`. / GitHub Pagesで操作画面を見られます。音声を作成してMP4を保存するには、展開したフォルダーの `start_ai-voice-comic-maker.bat` からWindows版を起動してください。


> **MIT License; your outputs remain yours.** You may use, modify, redistribute and sell the app, including in paid products and services, without individual permission from FURU. Retain the copyright and MIT license notices in copies or substantial portions of the software. External API fees and third-party terms are separate. / **アプリはMITライセンス。成果物の権利は従来どおり利用者に帰属します。** アプリの利用・改変・再配布・販売、有料商品やサービスへの組み込みに、FURUへの個別許可は不要です。ソフトウェアの複製または重要な部分には著作権表示とMITの許諾表示を残してください。外部API料金と第三者の条件は別です。

v2.0.5 — AI-driven 4-koma manga voiceover and video generation tool using Dual API Engine (Gemini & OpenAI) / Dual API Engine (Gemini & OpenAI) を使用したAI駆動の4コマ漫画フルボイス動画自動生成ツール

[!['ChatGPT Image 2026年6月25日 22_19_30'](https://github.com/user-attachments/assets/d850ac7f-aa1c-40cc-a378-b8c6673c726c)](https://youtu.be/pqYVxUUg0Cs?si=27g1I3tO2EuZkOuxJ)

## Introduction video / 紹介動画

[![Watch the AI Voice Comic Maker introduction / AI Voice Comic Makerの紹介動画を見る](https://i.ytimg.com/vi/tvRorkgMPao/hqdefault.jpg)](https://youtu.be/tvRorkgMPao)

**[Super FURU AI 4-koma System](https://github.com/FURUYAN1234/nano-banana-pro)** Integration / 連携対応
The generated voice comic videos provide overwhelming immersion for TikTok, Shorts, and social media platforms. / 生成された声付き動画は、TikTokやYouTube Shorts向けの動画素材として圧倒的な没入感を提供します。

**v1.8.7 (2026-10-01)** — OpenAI text/Vision default: GPT-6.1 Sol. / OpenAIテキスト・画像解析の既定をGPT-6.1 Solに更新。

Exclude page-footer and margin production credits from narration; preserve story dialogue, narration, signs, URLs and SFX. Validate text role and page region before/after correction and before speech. Missing classification stops synthesis without automatic paid retries. / ページ下部・余白のアプリ名、生成元、制作クレジットを読み上げ対象から除外します。OCRの文字役割とページ領域を検証し、校正前後・音声直前にも同じチェックを適用します。物語内の台詞、ナレーション、看板、必要なURL、擬音は下部にあっても保持します。分類が欠落した解析結果は、勝手に再課金せず音声生成を停止します。


Select from all 7 models, with Astra highest and GPT-6 Luna default. Fallback starts at the selected model and only moves downward; selection, attempts and adoption are shown. Unknown IDs are rejected before API calls. / 全7モデルを選択できます。GPT-6 Astraを最上位、GPT-6 Lunaを既定とし、選択モデルから下位のみ試行します。選択・試行・採用を表示し、未知IDはAPI呼び出し前に拒否します。価格は入力/出力USD per 1M tokensで表示し、推論トークンや処理回数で実費が変わります。


OpenAI fallback: `gpt-6.2-astra` → `gpt-6-astra` → `gpt-6.2-sol` → `gpt-6.1-sol` → `gpt-6.1-terra` → `gpt-6-sol` → `gpt-5.6-sol` → `gpt-5.6-terra` → `gpt-6-luna` → `gpt-5.6-luna`. GPT-6.1 Sol and Terra use a 32,768-token completion budget. Incomplete, refused and empty responses are rejected; output-budget exhaustion, authentication, billing/quota and policy failures stop retries. / 途中終了・拒否・空応答を成功扱いせず、出力上限到達・認証・残高不足・ポリシー拒否は連続試行を停止します。画像生成モデルは維持し、軽量発音推定には下記の現行モデルを使用します。


Pronunciation assistance for unknown English words uses `gpt-6-luna` with compatible completion parameters and no automatic retry. A failure is reported in the processing log and retains the dictionary fallback. Model Chain shows this helper separately from OCR/correction. / 辞書にない英単語の発音補助は`gpt-6-luna`を使用します。互換のある出力上限を設定し、自動再試行はしません。失敗時はログに示して辞書のみで続行します。Model Chainでは画像解析・校正と発音補助を分けて表示します。

## 🚀 Overview / 概要
AI Voice Comic Maker turns one four-panel manga image into a vertical short video with spoken dialogue. It detects Japanese or English and selects a voice synthesis route according to the language and the user’s TTS setting. / AI Voice Comic Makerは、4コマ漫画画像1枚から台詞を読み上げる縦型ショート動画を作ります。日本語と英語を判定し、漫画の言語とTTSの設定に応じて音声を合成します。

It provides seamless video assets for platforms like TikTok and YouTube Shorts, specifically optimized to read formats generated by Super FURU AI 4-koma System, supporting highly immersive comic expressions. / Super FURU AI 4-koma System などの漫画制作システムによって生成されたフォーマットに特化し、TikTokなどのプラットフォーム向けの動画素材として没入感のある表現をサポートします。

## ⚠️ Local Execution Only / ローカル実行専用
> **If the speech engines show as disconnected** on the public page, open the local app using the launcher above. GitHub Pages does not start the Node.js server, local voice engines or Remotion renderer on your PC. / **公開画面で音声エンジンが未接続と表示されたら**、上記のバッチでローカル版を開いてください。公開ページを開くだけでは、PCのNode.jsサーバー、音声エンジン、MP4書き出し用のRemotionは起動しません。

## Current Runtime Boundary / 現行ランタイム境界

- Start locally and use `http://127.0.0.1:5174` (or `http://localhost:5174`). Both UI and API bind to loopback; LAN and cross-origin API access are disabled. The UI creates an in-memory local session automatically. After restarting the backend, reload the page if a session error appears. No persistent authentication credential is created. / ローカル起動後、`http://127.0.0.1:5174`（または `http://localhost:5174`）を開いてください。UI/APIはこのPC内からのみ接続でき、外部サイトからのAPI操作を拒否します。接続時に一時セッションを自動作成します。サーバー再起動後にセッションエラーが出た場合はページを再読込してください。
- Upload one PNG/JPEG/WebP image, at most **20 MiB**. / アップロードはPNG/JPEG/WebP画像1枚、**20 MiB以下**です。
- Play the finished video on the completion screen and choose **Download** to save the MP4. While the local result is retained, reloading the completion page lets you save the same video again. Generated files are eligible for cleanup after 24 hours. / 完成画面で動画を再生し、**ダウンロード**からMP4を保存できます。アプリに動画が残っている間は、完成画面を再読込して同じ動画を再ダウンロードできます。生成ファイルは24時間経過すると整理の対象になります。
- New generated panels, voices and BGM are stored in `.runtime/`; uploads and final videos remain in `temp/` and `out/`. Vite does not copy `public/` into the website; Remotion explicitly uses `.runtime/`. Existing material in `public/` is preserved on disk but excluded from serving/builds. Previously bundled production materials have been preserved locally and are excluded from the current published site. Historical Git commits remain unchanged. / 新しい生成画像・音声・BGMは `.runtime/` に保存し、アップロード画像と完成動画は `temp/` と `out/` に保存します。既存の `public/` 内素材は削除せず、Web配信・ビルドから除外します。以前公開サイトへ混入した制作素材は手元に保全し、現在の公開サイトから除外します。過去のGit履歴は変更しません。

The current release is **v2.0.5**. It runs locally with a Vite UI, a Node/Express API server, local TTS services, and Remotion rendering. / 現行リリースは **v2.0.5** です。Vite UI、Node/Express APIサーバー、ローカルTTSサービス、Remotionレンダリングを組み合わせたローカル制作ツールです。

* **Ports / ポート**: The UI uses `http://127.0.0.1:5174/`; the backend API uses `http://127.0.0.1:3001/`. / UI は `http://127.0.0.1:5174/`、バックエンドAPIは `http://127.0.0.1:3001/` を使用します。
* **Japanese TTS routing / 日本語TTSルーティング**: Auto mode prefers VOICEVOX on `localhost:50021` and falls back to Supertonic 3 on `localhost:7789` when VOICEVOX is unavailable. Manual VOICEVOX / Supertonic 3 selection is also preserved through analysis and rendering. / Autoモードでは `localhost:50021` のVOICEVOXを優先し、使えない場合は `localhost:7789` のSupertonic 3へフォールバックします。手動選択したVOICEVOX / Supertonic 3も解析からレンダリングまで保持します。
* **Status checks / 状態確認**: The backend exposes health checks for local engines such as `/api/voicevox/status` and `/api/supertonic/status`, then writes the selected engine into the Remotion render payload. / バックエンドは `/api/voicevox/status` や `/api/supertonic/status` でローカル音声エンジンを確認し、選択されたエンジンをRemotionレンダリング用データへ渡します。
* **AI fallback / AIフォールバック**: Gemini text/vision uses the fallback chain starting with `gemini-helium`, while OpenAI uses `gpt-6.2-astra` → `gpt-6-astra` → `gpt-6.2-sol` → `gpt-6.1-sol` → `gpt-6.1-terra` → `gpt-6-sol` → `gpt-5.6-sol` → `gpt-5.6-terra` → `gpt-6-luna` → `gpt-5.6-luna`. / Geminiのテキスト/画像解析は `gemini-helium` 系のフォールバックチェーンを使い、OpenAIは `gpt-6.2-astra` → `gpt-6-astra` → `gpt-6.2-sol` → `gpt-6.1-sol` → `gpt-6.1-terra` → `gpt-6-sol` → `gpt-5.6-sol` → `gpt-5.6-terra` → `gpt-6-luna` → `gpt-5.6-luna` の順に切り替えます。

## ✨ Features / 機能

### 🧠 Dual API Architecture / Gemini & OpenAI 両対応
- **Automatic Engine Detection / 自動エンジン認識**: Enter either a Gemini API Key (`AIza...`) or an OpenAI API Key (`sk-...`), and the backend automatically routes the request to the optimal vision model. / ユーザーが入力したAPIキーの形式から、バックエンドが自動的に「Gemini」か「OpenAI (gpt-6.1-sol fallback chain)」かを認識し、最適なルーティングを行います。手動のトグルスイッチは不要です。
- **Accuracy & Contextual Fallback / 精度と文脈補完**: Gemini is recommended as the primary engine due to its superior Japanese OCR capabilities. However, when using OpenAI, the system applies a "Contextual OCR Verification" prompt to self-correct kanji misreadings based on conversational context. / 日本語OCRの精度において圧倒的に優れる **Gemini** の使用を強く推奨します。OpenAIを使用する場合は、誤読（ルビの誤認や濁点の欠落など）を軽減するため、AI自身に前後の文脈からテキストを再考証させる強力な自己検証プロンプトが実行されます。

### 🖼️ 2-Stage Analysis / 2段階解析
- **Vision OCR Analysis / 画像解析OCR**: Generates high-quality metadata from the uploaded comic image using Gemini or OpenAI, determining speaker, emotion, and bubble position. / アップロードされた漫画画像から、話者、感情、吹き出し位置を判定する高品質なメタデータを生成。
- **Emotion-to-Audio / 感情連動オーディオ**: Expands generated dialogue into fully voiced audio using VOICEVOX or Supertonic 3 for Japanese, and Edge-TTS for English. / 生成したセリフを、日本語ではVOICEVOXまたはSupertonic 3、英語ではEdge-TTSを使ってフルボイス音声へと拡張します。

### 🎬 Dynamic Panning / ダイナミックパンニング
- **Antigravity Camera Protocol Support / アンチグラビティ・カメラプロトコル対応**: This system is specially optimized to read comic inputs generated using the Antigravity Camera Protocol (extreme perspective distortion, steep angles, fish-eye, telephoto, etc.) produced by Super FURU AI 4-koma System. By natively supporting and recognizing these chaotic cinematic composition formats, the dynamic panning and zooming engines calculate optimal camera trajectories that perfectly match the intense panel layouts, preserving the dramatic intent. / 本システムは、Nano Banana 2 や ChatGPT Images 2.0 等で「アンチグラビティ・カメラプロトコル」（極端な遠近法、ローアングル、俯瞰、望遠圧縮、ダッチアングル等）を用いて生成された漫画フォーマットの読み込みに完全対応・最適化されています。ダイナミックパンニングやズームエンジンが、これらのカオスでシネマティックな特殊構図を正確に認識し、過激なコマ割りの意図を損なうことなく、完璧にシンクロする最適なカメラ軌道を自動計算します。
- **Intelligent Camera Work / 知能的カメラワーク**: Automatically pans the camera to the left or right side of the screen depending on the location of the speaker's bubble. / 話者の吹き出しの位置に応じて、カメラを自動的に画面の左右へパンさせるダイナミックな演出。
- **Ken Burns Effect / ケン・バーンズ効果**: Smooth zooming to increase impact and readability. / 緩やかなズームによって迫力と視認性を向上。

### ✨ Dual AI Automation / ダブルAI自動化
- **Casting AI / キャスティングAI**: AI proposes stable character casting by maintaining the same VOICEVOX ID, Supertonic voice ID, or Edge-TTS voice for recurring characters across panels. / AIがコマを跨いで同一の特徴を持つキャラクターに同じVOICEVOX ID、Supertonic Voice ID、またはEdge-TTS音声を割り当て、安定したキャスティングを提案します。
- **BGM AI / BGM自動生成**: AI determines the dominant emotion of the manga (Happy, Angry, Sad, etc. - 7 patterns) and dynamically generates a unique procedural 8-bit chiptune BGM track in real-time, randomizing scale, chord progressions, and waveforms. / AIが漫画全体の感情（喜怒哀楽など全7種類）を判定し、スケールやコード進行、波形を組み合わせて毎回異なる8bit風のBGM（チップチューン）をプロシージャルに自動作曲します。

### 🗣️ Bilingual Audio Support / 日英バイリンガル音声対応
- **Automatic Language Detection / 言語自動判別**: The system automatically detects whether the comic is in Japanese or English. / 画像内の言語（日本語・英語）を自動で検出・判別します。
- **Native English via Edge-TTS / Edge-TTSによるネイティブ英語**: For English comics, the system automatically bypasses VOICEVOX and connects directly to Microsoft Edge-TTS, rendering highly fluent, native English voiceovers. / 英語のコミックを検出した場合はVOICEVOXを迂回し、自動的にMicrosoft Edge-TTSへ接続。ネイティブで流暢な英語音声によるフルボイス動画化を実行します。

### 🎙️ Selectable Local TTS Engine (VOICEVOX / Supertonic 3) / 選択式ローカル音声エンジン（VOICEVOX／Supertonic 3）
- **Auto / VOICEVOX / Supertonic 3 selection**: In the drop phase, users can choose Auto, VOICEVOX, or Supertonic 3. Auto prefers VOICEVOX for Japanese when available and falls back to Supertonic 3 if VOICEVOX is not running. / ドロップ画面で Auto / VOICEVOX / Supertonic 3 を選択できます。Autoでは日本語音声にVOICEVOXを優先し、VOICEVOXが使えない場合はSupertonic 3へフォールバックします。
- **Supertonic 3 local server integration**: The backend checks `http://127.0.0.1:7789/v1/health`, assigns `F1-F5` / `M1-M5` voices by gender and personality, and calls `/v1/tts` for dialogue and title-call synthesis. / バックエンドは `http://127.0.0.1:7789/v1/health` でSupertonic 3を確認し、性別・性格に応じて `F1-F5` / `M1-M5` の声を割り当て、`/v1/tts` でセリフとタイトルコールを合成します。
- **Audio loudness normalization**: The final MP4 is normalized after Remotion rendering so Supertonic 3 output is not quieter than VOICEVOX in practical playback. / Remotionレンダリング後に最終MP4の音量を正規化し、Supertonic 3使用時もVOICEVOX相当の実用音量で再生できるようにします。

### 🌐 HD Video Export / 高画質エクスポート
- Instantly compile any comic into a Full HD (1080x1920) MP4 format. / 任意の漫画をフルHD (1080x1920) のMP4形式で一瞬でコンパイル。

## 🏗️ Unique Architecture Highlights / 固有アーキテクチャの要点
This system is not merely a video editor. It is an automated orchestration engine designed to convert static visual art into engaging auditory and spatial short-form content. / 本システムは単なる動画編集ツールではありません。静止画の視覚芸術を、魅力的な音声と空間的演出を伴うショート動画コンテンツへ変換するための自動化オーケストレーションエンジンです。

- **Contextual Reading & Tracking (文脈的読解とキャラクター追従)**: The AI does not merely process the manga as raw image data; it "reads" the narrative context. Even if a character's art style drastically changes across panels, the Vision AI understands their role and narrative continuity. It assigns a consistent speaker identity based on context rather than pixel-level similarity, ensuring the assigned voice remains perfectly stable throughout the comic. / AIは漫画を単なる画像データとして処理するのではなく、ストーリーの「文脈」として読解します。コマ間でキャラクターの絵柄が劇画調からちびキャラへと急激に変化した場合でも、文脈や役割から「同一人物」であると正確に追従し、割り当てられた声優（音声ID）が途中で変わってしまう事故を防ぎます。
- **2-Pass AI Dialogue Auto-Correction (2-Pass AI テキスト自動校正)**: The distorted fonts generated by AI manga generators often trigger OCR misreadings (e.g., parsing "活躍" as "洋題" or "躍"). Standard 1-Pass OCR prompts fail to resolve this due to visual noise. We implemented a 2nd-pass contextual pipeline: after extraction, the text payload is sent to the LLM (Gemini/OpenAI) along with the comic title. Purged of visual data, the AI successfully self-corrects spelling and grammar based on narrative flow, aligning both subtitles (`text`) and voice output (`pronunciation`). / 画像生成AIで作られた漫画の文字は歪みや滲みが強く、1パスのVision OCRでは「活躍」が「洋題」や「躍」と誤認識されるケースが多発していました。本システムでは、1次OCR完了直後に画像を除外したテキスト情報（タイトル＋全セリフ）のみを再度AIに送信する **2-Pass校正パイプライン** を確立。AIが文脈のみに集中することで、「活躍してた」等の正しい表現へ高精度に自動修復し、字幕（`text`）と発音（`pronunciation`）を同期して補正します。
- **Unbiased Physical Reading Order Sort (配列順序バイアスの解除と物理ソート)**: Forcing the AI to output dialogues in a specific reading order causes the model to bend physical coordinate data (`bubblePosition`) to justify its output sequence. We removed all reading order constraints from the AI prompt, allowing unordered dialogue outputs. The backend then programmatically sorts dialogue from right-to-left before generating video, completely eliminating layout desync (camera-audio mismatch) bugs. / プロンプトでAIに「右から左に読め」と読む順を強制すると、AIが読む順（セリフ順）を勘違いした際に、物理配置（`bubblePosition`）のデータを捻じ曲げて出力してしまい、カメラと音声がテレコになるバグが生じていました。AIへの順序制約を完全に撤廃して物理的な位置分類に専念させ、バックエンドで一律に右➔左へ物理ソートを行うことで、このバグを根本解決しました。
- **Multi-Panel Dialogue Deduplication (コマ跨ぎ重複セリフの自動除去 - Dedup Engine)**: If the Vision AI erroneously repeats the same speaker/dialogue combination across adjacent panels, the system detects these duplicates and automatically keeps the latter occurrence (where the bubble is usually captured more clearly) while purging the redundant entries. / GeminiなどのVision OCRが隣接するコマで同じセリフを重複して検出してしまった場合、システムが自動的に重複を検知し、吹き出しがより鮮明に描かれているはずの「後方コマ」のデータを正本として残し、重複した前方コマの不要データを自動除去（デダップ）します。
- **Super FURU Format Optimization (専用フォーマット最適化)**: Instead of randomly slicing panels, it specifically removes top/bottom headers and footers associated with the Super FURU AI 4-koma System system, slicing the manga into 4 perfect horizontal panels to minimize structural collapse. / ランダムにコマを切り出すのではなく、Super FURU AI 4-koma System システム特有の上下のヘッダー・フッターを正確に除外し、4つの横長コマとして完璧にスライスすることで、構造の破綻を最小限に抑えます。
- **Autonomous English Narration & Edge-TTS Pipeline (自律的な英語ナレーションと Edge-TTS 統合パイプライン)**: When the system detects that the comic script is written in English (via early linguistic check), it automatically bypasses the VOICEVOX pipeline (which only supports Japanese) and routes both panel dialogues and the title call directly to the Microsoft Edge-TTS engine. To ensure fluent and correct English speech, the system dynamically suspends all Japanese Katakana dictionary processing and passes raw English text directly to the designated voices (e.g. `en-US`, `en-GB`, `en-AU` Neural voices), eliminating silent rendering failures and phonetic errors. / 英語原稿判定時（自動検出）には、日本語専用の VOICEVOX 音声合成パイプラインを完全に迂回し、Microsoft Edge-TTS エンジンにダイレクト接続します。不自然なカタカナ変換処理（発音辞書）を自動的にスキップし、生の英文をそのまま en-US, en-GB, en-AU などの高品質な Neural 音声で再生することで、無音バグを完全に排除し、極めて流暢でネイティブな英語読み上げを実現します。
- **Supertonic 3 Local Fallback Pipeline (Supertonic 3 ローカルフォールバック統合)**: The app can now use Supertonic 3 as a fully local TTS engine through a Python HTTP server on `localhost:7789`. The UI preserves the user's selected TTS engine through both analysis and generation, the backend writes `ttsEngine` into Remotion `scriptData`, and the rendered credit switches to `Sound: Supertonic 3` when used. / Python HTTPサーバーとして動作する `localhost:7789` のSupertonic 3を、完全ローカルTTSエンジンとして利用できます。UIで選択したTTSエンジンは解析と生成の両方に引き継がれ、バックエンドはRemotion用 `scriptData` に `ttsEngine` を書き込み、使用時のクレジットも `Sound: Supertonic 3` に切り替わります。
- **Final MP4 Loudness Mastering (最終MP4音量マスタリング)**: After rendering, the server remasters the audio stream to a practical loudness target using ffmpeg, preventing Supertonic-generated voices and BGM from becoming too quiet in Windows video players or browser playback. / レンダリング後にffmpegで音声ストリームを実用音量へマスタリングし、Supertonic生成音声やBGMがWindows動画プレーヤーやブラウザ再生で小さすぎる問題を防ぎます。
- **Stateful Voice Mapping (状態保持ボイスマッピング)**: Implements a tracking memory algorithm to prevent the same voice ID from being assigned to different characters in a single session. / 単一セッション内で異なるキャラクターに同じ音声IDが割り当てられるのを防ぎます。
- **Alphanumeric Pronunciation Standardization (英数字・ガジェット・AI用語の発音標準化)**: The system features an extensive dictionary of over 100+ preset terms, resolving the open-source text-to-speech engine's native struggle with western alphanumeric brands. Instead of reading "Switch2" as "Switch-ni" (interpreting 2 as the Japanese word "ni"), or splitting "Webtoon" as "Web-TOON", the backend programmatically standardizes them to natural Japanese kana pronunciations (e.g. "スイッチツー", "ウェブトーン"). This vocabulary spans gaming hardware (Switch2, PS5 Pro), smart devices (iPhone16, Quest 3), OS (Windows 11), AI engines (GPT-4o, Claude 3.5), network protocols (5G, Wi-Fi 7), and scientific concepts (CO2, PM2.5). / VOICEVOXなどの音声合成エンジンが苦手とする英数字交じりの固有名詞や技術用語を、自然な日本語発音に標準化する辞書システムを実装。例えば「Switch2」が「スイッチに」と誤読されたり、「Webtoon」が「ウェブ・トゥーン（変なイントネーション）」と誤認識される問題を回避するため、100語以上のプリセット（Switch2, PS5 Pro, iPhone16, Windows 11, GPT-4o, Claude 3.5, 5G, Wi-Fi 7, CO2, PM2.5等）を登録。AI漫画で頻出するあらゆるテクノロジー・サブカル用語を滑らかに発音させます。
- **AI Dynamic Pronunciation Lookup Pipeline (AI動的発音推定パイプライン)**: For unknown English words or proper nouns not registered in the preset dictionary, the system automatically detects them (using a 3+ character regex filter) and queries the AI (Gemini or OpenAI) in real-time to obtain the standard Japanese Katakana pronunciation. To prevent redundant API calls, results are cached per session. This ensures that even obscure technical terms, new product names, or character names are read naturally in Japanese without silent failures or phonetic breakdown. / 静的辞書に登録されていない未知の英単語や固有名詞に対して、バックエンドが自動的に検出し（3文字以上の英単語が対象）、Gemini や OpenAI を使用して動的に一般的なカタカナ読みをリアルタイムで推定・置換する機能を実装。同一セッション内での重複APIコールを避けるため、推定結果はセッション単位でキャッシュされます。これにより、辞書にない最新のIT用語やキャラクターの固有名詞でも、不自然な誤読を極限まで減らして滑らかに読み上げることができます。

## Auto AI Model Fallback） / 🧠 Zenith Protocol（AIモデル自動切替
Following the philosophy of Super FURU AI 4-koma System, this system features a robust fallback mechanism (Zenith Protocol) that automatically switches to optimal alternative models upon API errors, rate limits, or transient service failures. / Super FURU AI 4-koma System の思想を踏襲し、APIエラー時や制限到達時、一時的なサービス障害時に自動的に最適な別モデルへフォールバックする仕組み（Zenith Protocol）を搭載しています。

All model lists are centralized in `AI_MODELS` in `server.js` and `openai-chat-contract.js`. Update the applicable list to synchronize its callers. / 全モデルリストは `server.js` の `AI_MODELS` と `openai-chat-contract.js`に集約されており、モデル入替時は該当リストを更新すると呼び出し元に反映されます。

### Gemini API Fallback Pipeline (画像解析 / Vision Analysis):
| Priority / 優先度 | Model / モデル | Use / 用途 |
|--------|---------|------|
| Primary | `gemini-helium` | Text and vision / 文章・画像解析 |
| Backup 1 | `gemini-3.6-flash` | Alternative / 代替候補 |
| Backup 2 | `gemini-3.5-flash-lite` | Lower-cost fallback / 低コスト候補 |
| Fallback | `gemini-3.1-flash-lite` | Final fallback / 最終候補 |

### OpenAI API Fallback Pipeline (画像解析 / Vision Analysis):
| Rank / 順位 | Model / モデル | Input/output USD per MTok / 入力/出力 USD per MTok |
|---|---|---|
| 1 | `gpt-6.2-astra` | $8/$40 |
| 2 | `gpt-6-astra` | $10/$50 |
| 3 | `gpt-6.2-sol` | $2/$10 |
| 4 | `gpt-6.1-sol` | $2/$10 |
| 5 | `gpt-6.1-terra` | $1/$5 |
| 6 | `gpt-6-sol` | $2/$10 |
| 7 | `gpt-5.6-sol` | $4/$20 |
| 8 | `gpt-5.6-terra` | $2/$12 |
| 9 (default) / 9 (既定) | `gpt-6-luna` | $0.10/$0.50 |
| 10 | `gpt-5.6-luna` | $0.20/$1.20 |

### Gemini API Fallback Pipeline (テキスト生成 / Text Generation):
| Priority / 優先度 | Model / モデル | Use / 用途 |
|--------|---------|------|
| Primary | `gemini-helium` | Text and vision / 文章・画像解析 |
| Backup 1 | `gemini-3.6-flash` | Alternative / 代替候補 |
| Backup 2 | `gemini-3.5-flash-lite` | Lower-cost fallback / 低コスト候補 |
| Fallback | `gemini-3.1-flash-lite` | Final fallback / 最終候補 |

### OpenAI API Fallback Pipeline (テキスト生成 / Text Generation):
| Rank / 順位 | Model / モデル | Input/output USD per MTok / 入力/出力 USD per MTok |
|---|---|---|
| 1 | `gpt-6.2-astra` | $8/$40 |
| 2 | `gpt-6-astra` | $10/$50 |
| 3 | `gpt-6.2-sol` | $2/$10 |
| 4 | `gpt-6.1-sol` | $2/$10 |
| 5 | `gpt-6.1-terra` | $1/$5 |
| 6 | `gpt-6-sol` | $2/$10 |
| 7 | `gpt-5.6-sol` | $4/$20 |
| 8 | `gpt-5.6-terra` | $2/$12 |
| 9 (default) / 9 (既定) | `gpt-6-luna` | $0.10/$0.50 |
| 10 | `gpt-5.6-luna` | $0.20/$1.20 |

## 📝 Setup & Launch / セットアップと起動

### 💻 One-Click Launch (Windows) / ワンクリック起動
1. **Download / ダウンロード**: Download the latest release ZIP from [Releases](https://github.com/FURUYAN1234/ai-voice-comic-maker/releases) and extract it (e.g. `C:\ai-voice-comic-maker-main`). / [Releases](https://github.com/FURUYAN1234/ai-voice-comic-maker/releases) ページから最新版ZIPをダウンロードし、任意の場所に解凍します（例: `C:\ai-voice-comic-maker-main`）。
2. **Run / 起動**: Connect to the internet and double-click `start_ai-voice-comic-maker.bat`. On first launch the batch prepares Node.js, the app dependencies, the MP4 rendering browser, VOICEVOX Engine, and Supertonic 3 as needed, then starts the app. It can use the existing speech engines or set up private copies under the current Windows user. Administrator access, Winget, and a separate Python installation are unnecessary. / インターネットに接続し、展開したフォルダーの `start_ai-voice-comic-maker.bat` をダブルクリックします。初回はNode.js、アプリの依存関係、MP4書き出し用ブラウザー、VOICEVOX Engine、Supertonic 3を必要に応じて準備し、そのままアプリを起動します。既存の音声エンジンを利用でき、未導入のものは現在のWindowsユーザーのフォルダーに用意します。管理者権限、Winget、別途のPython導入は不要です。
3. **Access / アクセス**: The browser will automatically open `http://localhost:5174`. / ブラウザが自動的に `http://localhost:5174` を開きます。

If both speech engines are new to this PC, allow time and disk space for their first downloads. The VOICEVOX CPU archive alone is about 1.9 GB. Keep the launcher open during setup. If a download stops, check the connection and start the same batch again. / どちらの音声エンジンも初めて使うPCでは、最初のダウンロードに時間と空き容量が必要です。VOICEVOX CPU版の圧縮ファイルだけで約1.9 GBあります。準備中は起動ウィンドウを開いておき、ダウンロードが途中で止まったときは接続を確認して同じバッチを再度起動してください。

### 🛠️ Manual Launch / 手動起動
If the batch file does not work, follow these steps: / バッチファイルが動作しない場合は以下の手順で起動できます:

#### 1. Node.js / Required / 必須
- **Download / 入手先**: [https://nodejs.org/](https://nodejs.org/) (LTS recommended / LTS版を推奨)
- Verify installation / インストール確認: `node -v` and `npm -v`

#### 2. Japanese TTS Engine / VOICEVOX or Supertonic 3 / どちらか必須

At least one local Japanese TTS engine is required. VOICEVOX remains the recommended default, and Supertonic 3 can be used as a local fallback or explicit alternative. / 日本語TTSエンジンは最低1つ必要です。VOICEVOXが標準推奨で、Supertonic 3はローカルフォールバックまたは明示選択の代替エンジンとして使えます。

##### VOICEVOX
- **Download / 入手先**: [https://voicevox.hiroshiba.jp/](https://voicevox.hiroshiba.jp/)
- Download and install the desktop application. / デスクトップアプリをダウンロードしてインストールしてください。
- **Launch VOICEVOX before starting the app** when using VOICEVOX. It must be running on `localhost:50021`. / VOICEVOXを使う場合は、アプリ起動前にVOICEVOXを起動してください。`localhost:50021` でリッスンしている必要があります。
- Verify / 確認: Open `http://127.0.0.1:50021/version` in your browser. If a version number appears, it's running. / ブラウザで `http://127.0.0.1:50021/version` を開き、バージョン番号が表示されればOKです。

##### Supertonic 3
- **Runtime / 実行環境**: A manual Supertonic 3 installation needs Python. The Windows batch can prepare its own copy for you. / Supertonic 3を手動で導入する場合はPythonが必要です。Windowsのバッチで起動する場合は専用のPythonを自動で準備できます。
- **Manual start / 手動起動**: Install `supertonic[serve]==1.3.1` into your Python environment and run `supertonic serve --host 127.0.0.1 --port 7789`. / 手動の場合はPython環境に `supertonic[serve]==1.3.1` を導入し、`supertonic serve --host 127.0.0.1 --port 7789` を実行します。
- Verify / 確認: Open `http://127.0.0.1:7789/v1/health`. A JSON response with `connected`-style health information means the server is reachable. / `http://127.0.0.1:7789/v1/health` を開き、ヘルスチェックJSONが返れば接続可能です。

#### 3. Remotion + Dependencies / Auto-installed via npm / npmで自動インストール
- Remotion is included in `package.json` and will be installed automatically by `npm install`. / Remotionは`package.json`に含まれており、`npm install` で自動インストールされます。
- If `npm install` fails for Remotion packages, try: / Remotionパッケージのインストールに失敗する場合:
  ```bash
  npm install @remotion/cli @remotion/renderer @remotion/bundler remotion
  ```
- Remotion requires **Chrome/Chromium** on your system for rendering. Most Windows PCs have Chrome installed. If not, install it from [https://www.google.com/chrome/](https://www.google.com/chrome/). / Remotionはレンダリングに**Chrome/Chromium**が必要です。未インストールの場合は[Chrome](https://www.google.com/chrome/)をインストールしてください。

#### 4. Launch / 起動
```bash
npm install
npm run dev
```
The browser will open `http://localhost:5174` automatically. / ブラウザが `http://localhost:5174` を自動で開きます。

### 🔑 About API Keys / APIキーについて
- A Gemini API Key or OpenAI API Key is required. / [Google AI Studio](https://aistudio.google.com/) で取得した Gemini APIキー、または [OpenAI](https://platform.openai.com/api-keys) の APIキー が必要です。

### Build from the command line / ソースから手動でビルドする

For a development build with Node.js installed, install dependencies from both lockfiles and build the app. / Node.jsを使って開発する場合は、ソースの展開先で本体とMCPの依存関係を入れ、ビルドします。

```powershell
npm ci
npm --prefix mcp ci
npm run build
```

## 💻 Tech Stack / 技術スタック
- **Frontend**: React / Remotion / **フロントエンド**：React／Remotion
- **Bundler**: Vite / **ビルドツール**：Vite
- **Backend**: Node.js / Express / バックエンド：Node.js／Express。
- **AI**: Google GenAI SDK (Gemini Helium / 3.6 Flash / 3.5 Flash-Lite / 3.1 Flash-Lite) / OpenAI SDK (gpt-6.1-sol / gpt-6-luna) / AI：Google GenAI SDK（Gemini Helium／3.6 Flash／3.5 Flash-Lite／3.1 Flash-Lite）とOpenAI SDK（gpt-6.1-sol／gpt-6-luna）。
- **Audio**: VOICEVOX API / Supertonic 3 local server / Microsoft Edge-TTS (English) / 音声：VOICEVOX API、Supertonic 3のローカルサーバー、英語用Microsoft Edge-TTS。

## ⚖️ Compliance & Legal Stance / 法的遵守について

### Japanese Copyright Law (Article 30-4) / 日本の著作権法（第30条の4）
This project is developed in full compliance with Article 30-4 of the Japanese Copyright Act, which allows for the exploitation of copyrighted works for information analysis and technological development of AI. / 本プロジェクトは、日本の著作権法第30条の4（情報解析目的の外での利用）に基づき、技術検証および情報解析を目的として開発されており、法的に適正な範囲内で公開されています。

### Official API Usage / 公式APIの利用
All generations are performed through the official Google Gemini API or OpenAI API. This system adheres strictly to the "Generative AI Forbidden Use Policy" and Terms of Service of each provider. / 本システムはGoogle公式のGemini API、およびOpenAI公式のAPIを介して動作しており、各社が定める「生成AI禁止事項」および利用規約を厳格に遵守しています。


## Terms & Output Rights / 利用条件・作品の権利

### MIT license for the app / アプリ本体はMITライセンス

From November 12, 2026, the current source of this app is available under the [MIT License](LICENSE). This applies to the program, bundled prompts and accompanying documentation that FURU has authority to license. / 2026年11月12日より、本アプリの現行ソースを[MITライセンス](LICENSE)で公開します。FURUが許諾権限を持つプログラム、同梱プロンプト、付属文書が対象です。

You may use, copy, modify, merge, publish, distribute, sublicense and sell the software, including paid redistribution, paid services and bundling with paid teaching materials, without individual permission, prior contact or a license fee to FURU. / 利用・複製・改変・結合・公開・配布・再許諾・販売ができます。有料再配布、有料サービスへの組み込み、有料教材への同梱にも、FURUへの個別許可・事前連絡・ライセンス料は不要です。

Include the copyright notice and the MIT permission notice in all copies or substantial portions of the software. The software is provided as is, without warranty, as stated in the license. / ソフトウェアのすべての複製または重要な部分に、著作権表示とMITの許諾表示を含めてください。ソフトウェアは、ライセンスに記載のとおり無保証で現状のまま提供します。

### Your outputs remain yours / 成果物の権利は従来どおり利用者に

Rights in the text, images, comics, audio, video and other works you create remain with you as before. FURU does not acquire rights in your outputs merely because you use this app, and the app's MIT license does not automatically apply to your outputs. / 作成した文章・画像・漫画・音声・動画などの成果物の権利は、従来どおり利用者に帰属します。アプリを使ったことを理由にFURUが成果物の権利を取得することはなく、アプリのMITライセンスが成果物へ自動的に適用されることもありません。

You may publish, sell, monetize and deliver your works without permission, fees or credit to FURU. If an output includes copies or modifications of the app's code or other licensed software, retain the applicable notices for those portions. / 自分の作品は、FURUへの許可・利用料・クレジット表記なしで公開・販売・収益化・納品できます。成果物にアプリのコードなどソフトウェアの複製・改変を含める場合、その部分には該当ライセンスの表示を残してください。

### Third-party materials and services / 第三者の素材・サービス

Third-party code, models, assets, voices, separately bundled projects and external services retain their own licenses and terms. API charges, attribution requirements and rights in source materials must be checked separately. This license does not grant rights that FURU does not hold. / 第三者のコード・モデル・素材・音声、同梱の別プロジェクト、外部サービスには、それぞれのライセンス・利用条件が適用されます。API料金、クレジット義務、入力素材の権利は別途確認してください。FURUが持たない権利をこのライセンスで許諾するものではありません。

### Earlier distributions / 過去の配布物

This change applies to the current source distributed with this MIT license and subsequent versions. Existing release ZIPs are not rewritten; check their attached license. Valid earlier permissions are not revoked. The [previous notices](docs/licenses/previous-notices.md) are retained as history. / 今回の変更は、このMITライセンスを添付した現行ソースと今後の版に適用します。既存のリリースZIPは書き換えていないため、添付のライセンスを確認してください。過去に有効に付与された許諾は取り消しません。[以前の表示](docs/licenses/previous-notices.md)は履歴として残しています。

## Browser security / ブラウザーの安全対策

This update further strengthens security while preserving the existing creation workflow. / 今回の更新では、既存の制作フローを保ちながらセキュリティをさらに強化しました。

The app limits script execution and API connections with Content Security Policy, disables embedded frames and form submissions, and sends no referrer. Open the app directly in its own tab. API keys remain sensitive while in memory; these protections do not guarantee the absence of every vulnerability. Every deployment checks dependencies, source safeguards and the built policy. / CSPでスクリプト実行・API接続先を制限し、埋め込み表示とフォーム送信を禁止、参照元情報を送信しません。アプリは直接タブで開いてください。メモリー内のAPIキーも機密情報であり、すべての脆弱性がないことを保証するものではありません。毎回のデプロイで依存ライブラリ・ソースの防御・ビルド後の設定を検査します。

## AI Manga Creative Suite / AIまんが制作エコシステム

This app is one component in a broader AI-assisted manga and story production workflow. / このアプリは、AIを活用した漫画・物語制作ワークフローの一部です。

### Ecosystem Components / 構成システム

#### 1. Super FURU AI 4-koma System / Super FURU AI 4コマシステム
A system specialized in creating 4-panel manga with AI. / AIを活用した4コマ漫画制作に特化したシステムです。
- [Explanation / 解説](https://note.com/happy_duck780/n/ndf063558c1f5)
- [Demo / デモ](https://furuyan1234.github.io/nano-banana-pro/)
- [Code / コード](https://github.com/FURUYAN1234/nano-banana-pro)

#### 2. AI Story Maker
A tool for generating creative stories and plots using AI. / AIを用いてクリエイティブなストーリーやプロットを生成するツールです。
- [Explanation / 解説](https://note.com/happy_duck780/n/nd3d972922868)
- [Demo / デモ](https://furuyan1234.github.io/story-maker/)
- [Code / コード](https://github.com/FURUYAN1234/story-maker)

#### 3. AI Character Sheet Maker / AIキャラクターシートメーカー
An assistant for designing detailed character sheets and settings. / 詳細なキャラクターシートや設定をデザインするための支援ツールです。
- [Explanation / 解説](https://note.com/happy_duck780/n/neccbebd7d957)
- [Demo / デモ](https://furuyan1234.github.io/character-sheet-maker/)
- [Code / コード](https://github.com/FURUYAN1234/character-sheet-maker)

#### 4. AI Comic Translation Tool / AI漫画翻訳ツール
A tool for translating manga into 10 languages using AI. / AIを使って漫画を10言語に翻訳するツールです。
- [Explanation / 解説](https://note.com/happy_duck780/n/ne462dfc55ec8)
- [Demo / デモ](https://furuyan1234.github.io/comic-translation/)
- [Code / コード](https://github.com/FURUYAN1234/comic-translation)

#### 5. 360° AI Panorama Generator / 360度AIパノラマ生成ツール
A tool that generates seamless 360-degree spatial backgrounds to provide background assets for manga and video. / シームレスな360度空間の背景を生成し、漫画や動画の背景素材として提供するツールです。
- [Explanation / 解説](https://note.com/happy_duck780/n/nb53b121fef88)
- [Demo / デモ](https://furuyan1234.github.io/panoforge/)
- [Code / コード](https://github.com/FURUYAN1234/panoforge)

6. **AI Voice Comic Maker (This Repository)** / AI Voice Comic Maker（このリポジトリ）
   A tool to automatically convert static 4-koma manga into fully voiced animated videos. / 静止画の4コマ漫画をフルボイスの動画に自動変換するツールです。
- [Explanation / 解説](https://note.com/happy_duck780/n/ndc6533c1512f)
- [Code / コード](https://github.com/FURUYAN1234/ai-voice-comic-maker)
---
*Developed by FURU* / *開発：FURU*

| **Tool / ツール** | **Role / 役割** | **Repository / リポジトリ** |
| --- | --- | --- |
| Super FURU AI 4-koma System / Super FURU AI 4コマシステム | AI 4-panel manga generation / AI 4コマ漫画生成 | [nano-banana-pro](https://github.com/FURUYAN1234/nano-banana-pro) |
| Story Maker | Story and plot generation / 物語・プロット生成 | [story-maker](https://github.com/FURUYAN1234/story-maker) |
| AI Character Sheet Maker / AIキャラクターシートメーカー | Character reference generation / キャラクター資料生成 | [character-sheet-maker](https://github.com/FURUYAN1234/character-sheet-maker) |
| AI Comic Translation Tool / AI漫画翻訳ツール | Manga translation and regeneration / 漫画翻訳・再生成 | [comic-translation](https://github.com/FURUYAN1234/comic-translation) |
| 360° AI Panorama Generator / 360度AIパノラマ生成ツール | 360-degree background generation / 360度背景生成 | [panoforge](https://github.com/FURUYAN1234/panoforge) |
| AI Voice Comic Maker / AI音声コミックメーカー | Voice comic video generation / フルボイス動画化 | [ai-voice-comic-maker](https://github.com/FURUYAN1234/ai-voice-comic-maker) |
| Monogatari Buzz Maker / 物語バズメーカー | Trend research and creative planning / トレンド調査・創作企画 | [viral-radar](https://github.com/FURUYAN1234/viral-radar) · [Guide / 解説](https://note.com/happy_duck780/n/ncc593101d77f) |
| Narration Video Maker / ナレーション動画メーカー | Video generation with narration, subtitles, and BGM / ナレーション・字幕・BGM付き動画生成 | [gemini-narration-studio](https://github.com/FURUYAN1234/gemini-narration-studio) · [Guide / 解説](https://note.com/happy_duck780/n/n97d49c1c98b1) |
| FURU Animation Studio / アニメ制作スタジオ | Animate manga with dialogue, music and sound effects / 漫画の人物を動かし、台詞・劇伴・効果音を合わせる | [GitHub](https://github.com/FURUYAN1234/furu-animation-studio) · [Guide / 解説](https://note.com/happy_duck780/n/nf9a11835069c) |
| FURU Voice Lens | Two-model speaker comparison / 2モデルによる声紋照合 | [GitHub](https://github.com/FURUYAN1234/furu-voice-lens) · [Guide / 解説](https://note.com/happy_duck780/n/n500688eb2cb5) |
| AI Image Bridge / クリスタ用AI画像編集プラグイン | Edit CLIP STUDIO PAINT layers with AI / クリスタのレイヤーをAIで編集 | [GitHub](https://github.com/FURUYAN1234/ai-image-bridge) · [Guide / 解説](https://note.com/happy_duck780/n/n6747a089fce7) |
| MiniMax H3 Video / MiniMax H3動画生成 | T2V, I2V and Ref2V workflows / 文章・開始画像・参照画像から動画生成 | [GitHub](https://github.com/FURUYAN1234/comfyui-h3-workflows) · [Guide / 解説](https://note.com/happy_duck780/n/n15e732b3147b) |
| MiniMax H3 MV / MiniMax H3ミュージックビデオ | Music videos from completed songs / 完成曲からMV制作 | [GitHub](https://github.com/FURUYAN1234/comfyui-h3-workflows) · [Guide / 解説](https://note.com/happy_duck780/n/ne8a84cb6db37) |
| KomaOrbit / 一枚絵から3D構図を探すツール | Explore viewpoints and export images / 視点の調整・画像出力 | [GitHub](https://github.com/FURUYAN1234/comfyui-h3-workflows) · [Guide / 解説](https://note.com/happy_duck780/n/n3f68482d5edd) |
| Long Video AnimeSharp Upscaler / 長尺動画AnimeSharpアップスケーラー | Video upscaling with audio retention / 音声を保持して動画を拡大 | [GitHub](https://github.com/FURUYAN1234/comfyui-long-video-upscaler) · [Guide / 解説](https://note.com/happy_duck780/n/n0f190160e307) |
| Japanese Song Creation / 日本語おまかせ作曲（LM Studio × YuE2） | Lyrics and song creation / 歌詞・歌の制作 | [GitHub](https://github.com/FURUYAN1234/ComfyUI-YuE2-Japanese) · [Guide / 解説](https://note.com/happy_duck780/n/n57df44cf7fd2) |
| Japanese Narration / 日本語おまかせナレーション | Voice consultation and speech synthesis / 声の相談・音声生成 | [GitHub](https://github.com/FURUYAN1234/ComfyUI-Local-Narration-Japanese) · [Guide / 解説](https://note.com/happy_duck780/n/nda7ed302d544) |
| MangaScreen JP / 日本語操作・原寸出力対応版 | Manga lines, fills and screentones / 漫画の線画・ベタ・網点処理 | [GitHub](https://github.com/FURUYAN1234/ComfyUI-MangaScreen-JP) · [Guide / 解説](https://note.com/happy_duck780/n/n5c89a250fb82) |
| AI Usage / 残量（旧：Codex Usage） | Windows AI usage overlay (Codex, Antigravity, Claude, Muse Code) / Codex・Antigravity・Claude・Muse Codeの残量表示ツール | [GitHub / ソースコード](https://github.com/FURUYAN1234/codex-usage-overlay) · [Guide / 解説](https://note.com/happy_duck780/n/n98e53f17d74a) |
| Local Handoff MCP / ローカルの作業引き継ぎ | Resume work between Codex and Antigravity in the same project folder / 同じ作業フォルダーでCodexとAntigravityの作業を引き継ぐ | [GitHub](https://github.com/FURUYAN1234/local-handoff-mcp) · [Guide / 解説](https://note.com/happy_duck780/n/n806c7bc6de94) |
| AI Tracer Nazori-kun / AIトレーサー なぞり君 | Replay inking and original-color fills in a browser / ブラウザーでペン入れと元色の彩色を再生 | [Web app / 公開アプリ](https://furuyan1234.github.io/ai-tracer-nazori-kun/) · [GitHub](https://github.com/FURUYAN1234/ai-tracer-nazori-kun) · [Guide / 解説](https://note.com/happy_duck780/n/n75301de9493a) |

## 🔄 ChangeLog / 更新履歴

### v2.0.5 (2027-01-02)

- When the local API check reports an unknown result (409) or that generation is not allowed (`request-not-allowed`, 403), Gemini and OpenAI requests stop after one attempt. The app no longer resends the request, tries another model or calls the API key invalid. / API検証の画面から使うとき、処理結果が不明（409）または生成が未許可（403 `request-not-allowed`）と返った場合は、GeminiとOpenAIのどちらも1回で止まります。同じ依頼の再送、別モデルでの試行、「APIキーが無効」という案内は行いません。
- Connection checks, comic analysis and Gemini TTS show the reason and what to check next. If dialogue correction or pronunciation assistance stops, the app keeps the text it already has and writes the reason to the log. / 接続確認・漫画の解析・Gemini TTSでは、止まった理由と次に確認することを画面に表示します。セリフ修正や発音補助で止まった場合は、手元の文章のまま続け、理由をログに表示します。
- Other errors, including rate limits and temporary outages, still move to the next model as before. / 混雑や一時的な障害など、ほかのエラーでは従来どおり次のモデルを試します。

### v2.0.4 (2026-12-27)

Gemini now starts with **Gemini Helium** (`gemini-helium`) for comic OCR and dialogue correction. / Gemini利用時は漫画の文字認識とセリフ修正に **Gemini Helium**（`gemini-helium`）を最初に使います。

[Standard pricing / 標準料金](https://aistudio.google.com/docs/pricing#gemini-helium) (2026-12-27) — USD per million tokens / 100万トークンあたりの米ドル単価。Input / 入力 $1.50 · Cached input / キャッシュ入力 $0.075 · Output including thinking / 思考を含む出力 $7.50.

### v2.0.3 (2026-12-14)

- Run the Windows launcher again to reopen a matching running app and keep its current server and port. / Windows起動バッチを実行し直すと、稼働中の同じアプリの画面が開き、既存のサーバーとポートを引き続き使えます。

### v2.0.2 (2026-12-12)

- GPT-6.3 Astra (`gpt-6.3-astra`) is an optional entry in the OpenAI model menu. Releases preserve the existing default and automatic model priority. / OpenAIのモデル選択にGPT-6.3 Astra（`gpt-6.3-astra`）を追加しました。既定モデルと従来の自動選択順はそのままです。
- GPT-6.3 Astra Standard rates per million tokens are USD 8 for input, USD 0.40 for cached input and USD 40 for output. For a request above 272,000 input tokens, the entire request uses rates of USD 16, USD 0.80 and USD 60 respectively. / GPT-6.3 Astra の Standard 参考単価は、100万トークンあたり入力 8 米ドル、キャッシュ済み入力 0.40 米ドル、出力 40 米ドルです。入力が 272,000 トークンを超えると、その要求全体に順に 16、0.80、60 米ドルの単価が適用されます。 [Official OpenAI rates / OpenAI公式料金](https://developers.openai.com/api/docs/models/gpt-6.3-astra)
- Published rates were reviewed on December 12, 2026. The GPT-5.6 Sol display was corrected to USD 5 input and USD 30 output per million tokens. / 2026年12月12日に公式料金を照合しました。GPT-5.6 Solの表示を100万トークンあたり入力5米ドル、出力30米ドルに訂正しました。

### v2.0.1 (2026-12-07)

On Windows, `start_ai-voice-comic-maker.bat` prepares Node.js, app dependencies and the MCP build. Codex can use the same runtime via the Windows MCP guide. The launcher also prepares the MP4 rendering browser, VOICEVOX Engine and Supertonic 3.

Windowsでは `start_ai-voice-comic-maker.bat` がNode.js・アプリの依存関係・MCP接続用のビルドを準備します。CodexもMCP導入ガイドの登録例から同じ実行環境を利用できます。初回にはVOICEVOX EngineとSupertonic 3も準備します。


### v2.0.0 (2026-11-28)

- Fixed an issue where a printed page title could be spoken and subtitled again during the story after the opening title call. Characters keep their dialogue when they say the same words as the title. / 冒頭で読み上げた題字が、本編でもう一度音声と字幕に入る不具合を修正しました。登場人物が題字と同じ文言を話す台詞は保持します。

### v1.9.3 (2026-10-27)

- Added GPT-6.1 Terra for OpenAI text/Vision and correction at $1 input / $5 output per million tokens; it follows Sol in the selectable fallback chain. Pronunciation and image generation routes remain unchanged. / OpenAIの文字・画像解析と校正にGPT-6.1 Terraを追加しました。入力$1・出力$5／100万トークンで、選択可能な経路ではSolの次に並びます。発音補助と画像生成の経路は従来どおりです。

### v1.9.2 (2026-10-15)

- [pronunciation] Moved unknown-English pronunciation assistance to GPT-6 Luna, with compatible completion parameters and no automatic retry. Dictionary fallback and processing-log warnings are retained. / 辞書にない英単語の発音補助をGPT-6 Lunaへ移行し、互換のある出力上限を設定しました。自動再試行はせず、失敗時の辞書フォールバックと処理ログを維持します。
- [model-chain] Removed retiring GPT-4 models from active choices and fallback routes. Model Chain shows OCR/correction and pronunciation from the same definitions used at runtime. / 終了予定のGPT-4系を選択肢とフォールバックから除外しました。Model Chainは画像解析・校正と発音補助を分け、実行と同じ定義から表示します。

### v1.9.1 (2026-10-07)

- Gemini OCR and correction now omits custom sampling settings and uses model defaults. / Geminiの文字認識・認識結果の修正で、独自のサンプリング設定を送らず、モデル標準設定を使用します。
- Image inputs, JSON output settings, and output limits are preserved. / 画像入力・JSON出力設定・出力上限を維持しています。

### v1.8.9 (2026-10-07)

- Check PNG/JPEG/WebP file signatures before image processing, reject disguised formats, and preserve previous uploads. Updated dependencies and added CSP/frame protection and mandatory release checks. / 画像処理前にPNG/JPEG/WebPのファイル署名を確認し、偽装形式を拒否して以前の素材を保持します。依存更新、CSP・埋め込み防御、デプロイごとの検査を追加しました。

### v1.8.8 (2026-10-04)
- Restrict local API/render servers to loopback with Host/Origin checks, temporary session authentication and CSRF protection. Cap image uploads at 20 MiB. / ローカルAPIと描画サーバーの接続範囲を制限し、Host/Origin検査・一時認証・CSRF対策・画像20 MiB上限を追加。
- Separate runtime assets from public builds and preserve previously published production materials locally before excluding them from the current site. / 制作素材を公開buildから分離し、以前の公開素材を手元に保全して現在の公開対象から除外。
- Publish the FURU application terms and retain the third-party notices. / FURUアプリ利用条件を明示し、第三者の表示を保持。

**v1.8.5 (2026-06-21)**
- [Feature / TTS] Supertonic 3をローカルTTSフォールバック兼ユーザー選択式エンジンとして追加しました。UIのTTS選択は解析・生成の両方に引き継がれ、Supertonic選択時はVOICEVOXキャスティングではなくSupertonic Voice IDでセリフとタイトルコールを合成します。 / Added Supertonic 3 as a local TTS fallback and user-selectable voice engine. The selected TTS engine is preserved through both analysis and generation, and Supertonic mode synthesizes dialogue and title calls with Supertonic voice IDs instead of VOICEVOX casting.
- [Fix / Audio] Supertonic 3生成音声とBGMが小さすぎる問題を防ぐため、Remotionレンダリング後の最終MP4に音量正規化を追加しました。 / Added final MP4 loudness normalization after Remotion rendering so Supertonic 3 voices and BGM are not too quiet in practical playback.
- [Docs / Launcher] `start_ai-voice-comic-maker.bat` のVOICEVOX待機を非ブロック化し、Python環境がある場合はSupertonic 3を確認・導入・起動する流れをREADMEに明記しました。 / Documented the launcher flow that avoids blocking forever on VOICEVOX and checks, installs, and starts Supertonic 3 when Python is available.

**v1.8.4 (2026-06-19)**
- [Fix / Fallback Chain] ボイスコミックのVision OCRと2-Pass校正のフォールバック順を最新仕様に同期し、OpenAI Visionを `gpt-4.1` → `gpt-4.1-mini` → `gpt-4.1-nano` → `gpt-4o` に更新しました。Gemini/OpenAI校正処理も単発ではなく全候補モデルを順番に試行し、OCR/校正タイムアウトを実運用向けに拡張しました。 / Synchronized the voice-comic Vision OCR and 2-pass correction fallback chains with the latest model policy. OpenAI Vision now tries `gpt-4.1` → `gpt-4.1-mini` → `gpt-4.1-nano` → `gpt-4o`, and both Gemini/OpenAI correction passes now walk all configured fallback models with longer production-friendly timeouts.

**v1.8.3 (2026-05-31)**
- Added full support for the "Antigravity Camera Protocol" format, ensuring the dynamic panning and zooming engines perfectly synchronize with chaotic cinematic compositions (extreme perspectives, low angles, etc.) generated by Nano Banana 2 and ChatGPT Images 2.0. / [Feature] 「Antigravity Camera Protocol（アンチグラビティ・カメラプロトコル）」のフォーマット読込に完全対応。極端な遠近法やローアングル等の激しいカメラワークと強烈なパース歪みを持つNano Banana 2 / ChatGPT Images 2.0由来の特殊構図において、ダイナミックパンニングやズームエンジンが完璧にシンクロするよう最適化を行いました。

**v1.8.2 (2026-05-31)**
- Fixed DOM warning by placing API key password input in a form and enabled Enter key submission. / [Fix] APIキー入力欄をform化してDOM警告を解消し、Enterキーでの送信に対応しました。
- Fixed 404 error caused by missing favicon.ico. / [Fix] favicon.ico が未設定で404エラーになっていた問題を解消しました。

**v1.8.1 (2026-05-29)**
- Fixed a bug where WAV files were corrupted for English manga (when using Edge-TTS). Improved the process to properly convert Edge-TTS generated MP3 data into PCM WAV before saving, resolving the issue where video generation would stop midway. / [Fix] 英語の漫画（Edge-TTS使用時）でWAVファイルが壊れるエラーを修正。Edge-TTSが生成するMP3データを正しくPCM WAVに変換してから保存するよう改善し、動画生成が途中で停止する問題を解消しました。

**v1.8.0 (2026-05-29)**
- Unified all 7 AI model fallback lists in server.js to match the Nano Banana Pro 4.4.5 optimized specification and centralized them into a single `AI_MODELS` constant block for easy model swapping. / [Major / 大幅改変] **Nano Banana Pro 4.4.5 最適化APIフォールバックリスト統一 + モデル集約化**: server.js内の全AIモデルフォールバックリストﾈ7箇所ﾉをNano Banana Pro 4.4.5指定の最適化リストに完全一致させました。さらに、全モデルリストをファイル先頭の `AI_MODELS` 定数に集約し、モデル入替時は1ブロックの変更だけで全箇所に反映される設計にリファクタリングしました。
  - **Gemini text/images**: `gemini-3.5-flash` → `gemini-2.5-flash` → `gemini-2.5-pro` → `gemini-flash-latest` → `gemini-pro-latest` / **Geminiテキスト/画像**: `gemini-3.5-flash` → `gemini-2.5-flash` → `gemini-2.5-pro` → `gemini-flash-latest` → `gemini-pro-latest`
  - **OpenAI Vision**: `gpt-4.1` → `gpt-4o` → `gpt-4.1-mini` / **OpenAIテキスト**: `gpt-4.1` → `gpt-4.1-mini` → `gpt-4.1-nano` → `gpt-4o`
- [UI: Renamed API switch buttons to "🔄 API Switch (Gemini / OpenAI)" for clearer user experience. / ユーザー体験改善] **API切替ボタンの明確化**: 「APIを切替」「⚙️ APIキーを変更」ボタンを「🔄 API切替（Gemini / OpenAI）」に変更しました。
- [Doc: Expanded the Zenith Protocol section with full Gemini/OpenAI fallback list tables. / ドキュメント] **README大改修**: Zenith ProtocolセクションをGemini・OpenAI両APIのフォールバックリスト一覧表に拡張しました。

**v1.7.9 (2026-05-28)**
- [Model Restore / Deploy] Restored original model definitions (gemini-3.5-flash, gemini-2.5-flash, gpt-4.1) and executed production deploy. / オリジナルのモデル定義（gemini-3.5-flash, gemini-2.5-flash, gpt-4.1）に復元し、正式版デプロイを行いました。

**v1.7.8 (2026-05-28)**
- [Model Sanitization / Deploy] Completely removed remaining legacy/hallucinated model names from documentation to ensure absolute system stabilization, and executed production deploy. / ドキュメント内に残存していた架空のプレビューモデル名を完全に排除し、正式版デプロイを行いました。

**v1.7.3 (2026-05-28)**
- Cleaned up remaining legacy/hallucinated model definition in server.js and synced to stable production model gemini-2.0-flash. / [Model Sanitization] 過去の自動化・実験の痕跡として残存していた「実在しない架空のプレビューモデル名」をコードから完全に排除し、現在実在する安定モデル（gemini-2.0-flash）に正常化。

**v1.7.2 (2026-05-28)**
- Removed taskkill /F /IM node.exe from startup script to prevent unintended termination of other Node.js processes. / [Fix] 起動バッチファイルから不要な taskkill /F /IM node.exe を削除し、他プロセス（VOICEVOX等）への意図しない終了干渉を根絶。

**v1.7.1 (2026-05-27)**
- Fixed a bug where downloaded files had millisecond timestamps. Updated the frontend to download files using the correct server-generated naming format (`voice_comic_JP/EN_Title_YYYYMMDDHHmmss.mp4`). / [Fix] ダウンロードされる動画ファイル名がミリ秒タイムスタンプ（`voice_comic_xxxxxx.mp4`）のままになっていたバグを修正。サーバー側で生成した正しい命名規則（`voice_comic_JP/EN_タイトル名_年月日時分秒.mp4`）でフロントエンドからそのままダウンロードできるように変更しました。

**v1.7.0 (2026-05-27)**
- Modified video file naming logic to automatically name output files according to the detected language, title (sanitized), and a 14-digit local timestamp (e.g., `voice_comic_JP_Title_YYYYMMDDHHmmss.mp4`). / [Feature] 日本語・英語の言語判定に連動し、出力する動画ファイル名のフォーマットを指定の形式（`voice_comic_JP_タイトル名_年月日時分秒` / `voice_comic_EN_タイトル名_年月日時分秒`）で保存されるように変更。タイトルの禁止文字を自動サニタイズし、ローカル時間タイムスタンプのみ（年月日時分秒 14桁）を付与して保存します。

**v1.6.8 (2026-05-27)**
- Modified video file naming logic to automatically name output files according to the detected language, title (sanitized), local timestamp, and a 13-digit millisecond timestamp (e.g., `voice_comic_JP_Title_YYYYMMDDHHmmssTimestamp.mp4`). / [Feature] 日本語・英語の言語判定に連動し、出力する動画ファイル名のフォーマットを指定の形式（`voice_comic_JP_タイトル名_年月日時分秒数字13桁` / `voice_comic_EN_タイトル名_年月日時分秒数字13桁`）で保存されるように変更。タイトルの禁止文字を自動サニタイズし、ローカル時間と13桁のミリ秒タイムスタンプを付与して保存します。

**v1.6.7 (2026-05-26)**
- Fixed dialogue reading order sorting logic to sort left-to-right when isEnglish is enabled, and added detailed explanation of the AI Dynamic Pronunciation Lookup Pipeline to README.md. / [Fix] 英語判定（isEnglish）が有効な場合において、セリフ（吹き出し）の読む順番（ソート）を英語の視線移動に合わせて「左→右」にソートするよう修正。また、READMEに「AI動的発音推定パイプライン」の詳細アーキテクチャ解説を追加。

**v1.6.6 (2026-05-26)**
- Fixed dialogue reading order sorting logic to sort from left-to-right (instead of Japanese right-to-left) when isEnglish is enabled. / [Fix] 英語判定（isEnglish）が有効な場合、セリフ（吹き出し）の物理的な読む順番（ソート）を日本語の「右→中→左」ではなく、英語の視線移動に合わせた「左→中→右」にソートするよう修正。

**v1.6.5 (2026-05-26)**
- Stable release completing the migration to Edge-TTS for English manga voice synthesis, along with build and deployment health checks. / [Feature] 英語音声合成機能のEdge-TTS完全移行、およびビルドとデプロイの健全性を高めた安定版。

**v1.6.4 (2026-05-26)**
- Fixed a ReferenceError where MsEdgeTTS was not imported in server.js, causing the English TTS pipeline to fail silently and generate silent audio. / [Fix] server.js 内に msedge-tts モジュール（MsEdgeTTS, OUTPUT_FORMAT）がインポートされておらず、音声合成実行時に ReferenceError で処理が失敗していた致命的バグを修正。
- Directed syntax and network error output inside Edge-TTS synthesize catch blocks directly to the frontend session log viewer for better observability. / [Fix] Edge-TTS の音声合成およびタイトルコールの catch ブロックに sessionLog によるログ転送を追加し、不具合発生時にフロントエンド画面で詳細なエラーメッセージが視覚的に追従・検知できるように改善.

**v1.6.3 (2026-05-26)**
- Fixed an issue where VOICEVOX was incorrectly called instead of Edge-TTS for English manga voice synthesis, and bypassed Katakana pronunciation dictionary adjustments for English texts. / [Fix] 英語漫画判定時において、音声合成（セリフおよびタイトルコール）をVOICEVOXからEdge-TTSへ完全に分岐し、不要なカタカナ発音辞書適用をスキップするよう修正。
- Forwarded the isEnglish flag to scriptData.json to correctly trigger English outtro slides and audio credits in the rendered video. / [Fix] scriptData.json に isEnglish フラグを正常に出力することで、動画アウトロ（紹介画面・クレジット）が英語に切り替わるように対応。

**v1.6.2 (2026-05-26)**
- Fixed issues where English manga titles were translated into Japanese during OCR analysis (especially with gpt-4o), and enhanced the auto-restoration logic from header text candidates. / [Fix] 英語漫画のOCR解析時（特にOpenAI/gpt-4o使用時）にタイトルが日本語に和訳される問題を修正し、大文字等のヘッダーテキストから自動復元する処理を強化。
- Auto-translates and maps Japanese speaker names (e.g. "黒髪の女性", "張り紙") to English (e.g. "Black-haired woman", "Paper sign") during English manga parsing, ensuring speaker labels in both the UI preview and the final video outtro/credits are displayed entirely in English. / [Fix] 英語漫画のOCR解析時に、抽出された日本語の話者名（「黒髪の女性」「張り紙」等）を自動的に英語話者名（「Black-haired woman」「Paper sign」等）に変換・マッピングする処理を実装し、UIプレビューやアウトロ・字幕でもすべて英語で統一されるように改善。

**v1.6.1 (2026-05-26)**
- Added Edge-TTS connection status indicator ("Edge-TTS Connected") in the frontend setup UI. / [Feature] フロントエンドUIにEdge-TTS接続ステータスインジケーター（「Edge-TTS 接続中」）を表示するよう改善。
- Implemented dynamic badge switching to automatically update the status from "VOICEVOX Connected" to "Edge-TTS Active" when an English manga is processed. / [Improve] 英語漫画検出時に、フロントエンドのステータスバッジを「VOICEVOX接続中」から「Edge-TTS稼働中」へ自動的に切り替える動的バッジ切替機能を実装。
- Implemented an AI dynamic pronunciation lookup pipeline. Uses Gemini or OpenAI to dynamically resolve and convert unknown English words or proper nouns in subtitles to natural Japanese Katakana. / [Feature] AI動的発音推定パイプライン（AI Pronunciation Lookup Pipeline）を導入。静的辞書に登録されていない未知の英単語や固有名詞に対して、Gemini や OpenAI を使用して動的にカタカナ読みを推定・置換する機能を実装。
- Optimized performance by caching AI pronunciation results per session to prevent duplicate API requests for the same word in a single video. / [Optimize] 同一セッション内での重複APIコールを避けるため、AI発音推定の結果をセッション単位でキャッシュする仕組みを導入。
- Removed temporary/unused files like `public/audio/bgm.wav` to maintain repository hygiene. / [Clean] 開発中の一時的な `public/audio/bgm.wav` などの不要ファイルを削除。

**v1.6.0 (2026-05-25)**
- Fixed a syntax error in server.js's prompt text where unescaped backticks caused a SyntaxError ('Unexpected identifier dialogues'), crashing the backend on startup and blocking VOICEVOX connections. / [Fix] server.js 内のプロンプトテキストで、バッククォートがエスケープされずに構文エラー（SyntaxError: Unexpected identifier 'dialogues'）を引き起こし、バックエンドが起動直後にクラッシュするバグを修正。VOICEVOX 接続確認等の通信遮断問題を解消。

**v1.5.9 (2026-05-25)**
- Fixed an invalid import error in App.jsx. / [Hotfix] App.jsx の無効な import エラーを修正。

**v1.5.8 (2026-05-25)**
- Fixed a frontend state management bug where progress logs were improperly deduplicated. / [Fix] フロントエンドの状態管理において古い進捗ログが重複排除されるバグを修正し、動画生成中のターミナルログが確実に全行表示されるよう改善。
- Restructured the 2-Pass AI auto-correction payload to include the manga title, allowing the LLM to self-correct contextual keywords in the title itself. / [Fix] 2-Pass AIテキスト校正のペイロードにタイトルを含め、AIが文脈に基づいてメタデータのタイトルも「桶 ➔ 樽」のように自己修正（自己書き換え）できるようアーキテクチャを改修。
- Strictly hardened the Vision OCR prompt to coerce OpenAI models into parsing minor texts like posters, flags, and signs, eradicating text skipping issues. / [Improve] OpenAIモデルの特性に合わせ、Vision OCRプロンプトを徹底的に厳格化。張り紙、看板、旗などの小物テキストを抽出対象として強要し、読み飛ばし（ハルシネーション）を根絶。

**v1.5.7 (2026-05-25)**
- [Optimize] Automated the full deployment protocol and reinforced repository build health. / フルデプロイプロトコルの自動化を実行し、ビルドとデプロイの健全性を強化。

**v1.5.6 (2026-05-25)**
- Fixed English dictionary matching to use lookarounds to prevent partial word mistranslations like `NEKO` to `NEケーオー`. / [Fix] VOICEVOX音声合成前の英語辞書置換処理において、単語境界の判定がないため `NEKO` の `KO` などが誤って部分置換されるバグをルックアラウンド ((?<![a-zA-Z0-9]), (?![a-zA-Z0-9])) を導入して解決。
- `It's` was mistranslated to `IT` ('アイティー') by adding a guard statement in the conversion callback. / [Fix] 大文字小文字を区別しない正規表現置換により、代名詞の `It` が IT技術用語の `IT`（アイティー）と誤判定されて `アイティー's` と置換されてしまう不具合を防止するガード処理を追加。 / Fixed a bug where pronoun `It`
- Resolved a port-lock issue caused by zombie node processes on Windows to ensure test correctness and prevent old error replication. / [Fix] Windows環境で前回の古いNodeプロセスがポート3001を占有したままゾンビ化し、古いコードのバグ (`bgmAudioPath is not defined`) が再現する問題を防ぐため、プロセスの一掃およびテスト体制を強化。

**v1.5.5 (2026-05-25)**
- Resolved ReferenceError where `bgmAudioPath` was not defined during video rendering by properly storing the generated BGM path in the session and restoring it during the generate API call. / [Fix] BGMの感情動的生成時に、評価されたBGMファイルパス `bgmAudioPath` がセッション情報に保存されていなかったため、動画生成（`/api/generate/:sessionId`）時に `bgmAudioPath is not defined` の ReferenceError で動画生成プロセスが途中でクラッシュする不具合を解決。

**v1.5.4 (2026-05-25)**
- Sanitized uploaded image filenames to a fixed format (`source${ext}`) to prevent environment-specific character encoding issues on Windows and directory traversal vulnerabilities. / [Fix] アップロード画像ファイル名を一律で `source${ext}` に固定化し、マルチバイト（日本語）ファイル名によるWindows文字コードエラーやディレクトリトラバーサル攻撃へのセキュリティ脆弱性を根絶。
- Refactored the hardcoded 2x2 grid image slicer to calculate rows dynamically (`Math.ceil(panelCount / cols)`) and slice panels in proper right-to-left order, resolving duplicate image rendering bugs for manga with 5+ panels. / [Fix] `grid` レイアウトでのコマ切り出し処理を動的グリッドに修正。従来の cols=2, rows=2 固定で4コマ目以降がすべて複製画像になっていた重大なバグを解消し、5コマ以上のグリッド漫画でも正しく右→左、上→下の順でコマ分割されるように改善。
- Implemented a graceful port collision (EADDRINUSE) handler that prints actionable hints before exiting instead of throwing an unhandled exception. / [Fix] サーバー起動時にポート3001が既に別プロセスで使用されている場合（EADDRINUSEエラー時）、プロセスが異常終了する前に分かりやすい案内メッセージを表示して安全に終了するハンドラーを追加。

**v1.5.3 (2026-05-25)**
- Implemented a pipeline locks exclusive control mechanism (`.pipeline_lock`) to prevent concurrent rendering collisions. Added an automatic cleanup routine for stale lock files at startup. / [Feature] ロックファイル `.pipeline_lock` による二重起動防止（排他制御）機能を実装。並列実行時に発生するRemotionレンダラーのクラッシュやサーバー資源の枯渇を完全に防止。サーバー起動時に古いロックファイルを自動消去する回復ロジックも追加。
- Added a 30-second stage timeout to all VOICEVOX HTTP requests to prevent server infinite hanging when the synthesizer engine hangs. / [Fix] VOICEVOX の API コール (`audio_query` / `synthesis`) に対し、`AbortController` を使用した30秒の個別タイムアウト制御を追加。VOICEVOXエンジン側がハングした場合でもサーバーが無限にフリーズする不具合を解消。

**v1.5.2 (2026-05-25)**
- Resolved a 404 video playback/download error by deferring session deletion from 5 minutes to 24 hours, while keeping only log memory cleanup at 5 minutes. / [Fix] 動画生成完了から5分後に、インメモリセッションデータごと早期削除されていたバグを修正。ログデータのみを5分後に消し、セッションデータは24時間後のGCまで維持するようにしたため、5分以上経過した後の動画再生・ダウンロード時における404エラー（動画が見つかりません）を防止。
- Prevented pipeline render crashes when BGM file generation fails by automatically falling back to default `"audio/bgm.wav"`. / [Fix] 感情に基づくプロシージャルBGM生成が失敗した場合、動画レンダリングエンジンがファイル欠損（ENOENT）で全クラッシュするバグを修正。BGMが未生成時はデフォルトの `"audio/bgm.wav"` に安全にフォールバックするロジックを実装。
- Prevented server crashes by robustly handling non-string inputs in pronunciation parsing. / [Fix] OCRや2-Pass校正結果でセリフが `undefined` や `null` の場合に、`applyPronunciationDict` 内で `TypeError` クラッシュを起こすバグを堅牢化ガードにより修正。
- Fixed an in-memory session leak during user cancellation by registering a 5-minute cleanup schedule. / [Fix] ユーザーが生成を途中で「キャンセル（中断）」した際、一時ファイルは消えるがインメモリセッションが残るメモリリークを修正。キャンセル時にも5分後の自動クリーンアップスケジュールを登録。
- Added safety guards for empty or broken image uploads to fail early and informatively instead of causing calculation errors. / [Fix] 画像ファイルが破損していてメタデータ（幅・高さ）が取得できない場合に `NaN` 計算による sharp エラーに繋がるのを防ぐため、バリデーションチェックを追加して安全に処理を打ち切るように修正。

**v1.5.1 (2026-05-25)**
- Fixed a concurrency issue where BGMs from concurrent sessions overwrote each other by making BGM filenames session-specific and updating VoiceComic.tsx to load BGMs dynamically. / [Fix] 複数セッション実行時のBGM上書き競合バグを修正。BGMファイル名をセッション毎にユニーク化 (`session_TIMESTAMP_bgm.wav`) して隔離し、VoiceComic.tsxで動的にBGMを読み込む設計に変更。
- Prevented failure on catch blocks when logging API validation failures without message properties. / [Fix] APIキー検証時の例外処理で、エラーオブジェクトのmessageプロパティが存在しない場合に次のフォールバックに進めずクラッシュするバグを安全ガードにより修正。
- Avoided memory leaks by explicitly deleting session entries from the in-memory map. / [Fix] セッション完了時・エラー時および24時間の自動クリーンアップ時に、インメモリの `sessions` Map からもデータを明示的に削除して解放し、メモリリークを解消。
- Added missing names for speaker 3 and 9 in frontend voice mapping to prevent plain ID display. / [Fix] App.jsx の `voiceNames` マップに、ボイスプールやタイトルコールで使用されているずんだもん(3)と波音リツ(9)の定義を追加し、キャスト画面でのID生表示を修正。

**v1.5.0 (2026-05-25)**
- Increased Express request timeout to 30 minutes to prevent socket drop during rendering. / [Fix] Expressサーバーのリクエストタイムアウト制限を30分に明示的に延長し、動画生成の長時間化による接続の強制切断バグを防止。
- Replaced hardcoded '1.3.4' string with dynamically loaded package version. / [Fix] server.js内で古いバージョン表記が '1.3.4' のままハードコードされていた不整合を修正し、package.json から動的にバージョンを読み取る仕様に変更。
- Added a 25-second timeout to the Gemini API key verification request to prevent UI freeze on connection hang. / [Fix] APIキー設定画面におけるGeminiの検証API呼び出しに25秒のタイムアウト制御を追加し、接続ハングによる画面フリーズを防止。
- Updated default runtime model value to gemini-2.0-flash. / [Improve] デフォルトモデル（runtimeModel）の初期値を gemini-2.0-flash から最新の gemini-2.0-flash へ変更。

**v1.4.9 (2026-05-25)**
- gpt-4o-mini. / [Fix] OpenAI API側の存在しないモデル名がリストに混入していたバグを修正し、実在する gpt-4o / gpt-4o-mini に差し替え。 / Fixed non-existent OpenAI model names in the lists and replaced them with gpt-4o
- Implemented a 25-second timeout on all OpenAI API client requests to prevent server-side infinite hanging. / [Fix] OpenAI APIの各呼び出し（API検証、OCR画像解析、および2-Passテキスト校正）に25秒のタイムアウトを設定し、レスポンスのハングによるサーバー全体のフリーズを防止。

**v1.4.8 (2026-05-25)**
- Migrated Gemini API models to support gemini-2.0-flash and gemini-flash-latest. / [Feature] Gemini APIモデルの非推奨化に対応。
- gemini-pro-latest. / [Improve] OCR画像解析および校正時のGemini API呼び出しに25秒のタイムアウト制御を追加し、エラー時は gemini-1.5-pro / gemini-pro-latest に安全にフォールバックするロジックを実装。 / Implemented a 25-second timeout on Gemini API requests with a safe failover to gemini-1.5-pro

**v1.4.7 (2026-05-24)**
- Added a detailed architectural explanation for the Alphanumeric Pronunciation Standardization dictionary in README.md. / [Improve] READMEに「英数字・ガジェット・AI用語の発音標準化辞書」に関する詳細解説を追加。
- Executed version release and complete environment backup protocols. / [Deploy] リリースと環境フルバックアップの一気通貫プロトコルを実行。

**v1.4.6 (2026-05-24)**
- Expanded the preset pronunciation dictionary (`PRONUNCIATION_DICT`) to include a wide variety of alphanumeric terms across multiple categories (gaming, gadgets, OS, AI models, network standards, military, science). This prevents voiceover misreadings like "Switch2" being synthesized as "Switch-ni". / [Improve] 音声合成発音補正辞書（`PRONUNCIATION_DICT`）に、数字付きの最新ゲーム機、ガジェット、AIモデル、OS、規格、ミリタリー、科学用語など多岐にわたるジャンルの単語を追加・充実。これにより、「Switch2」を「スイッチに」と誤読するなどの英数字誤認識問題を大幅に改善しました。

**v1.4.5 (2026-05-23)**
- Implemented a 2-Pass AI dialogue auto-correction system and unbiased physical reading order sorting. Corrects OCR typos (e.g. "躍してた" ➔ "活躍してた") by letting AI re-evaluate textual context in a 2nd pass without visual noise. Eliminated right-to-left layout biases by allowing unordered panel array outputs and sorting them purely programmatically based on physical bubblePosition coordinates, fixing audio-camera desync bugs. / [Feature] 「2-Pass AIテキスト自動校正（Contextual Dialogue Correction Pass）」および「配列順序バイアス解除による物理配置ソート」を実装。1次OCR完了後に、画像情報なしでセリフのコンテキストのみをAIに再評価させることで、画像生成AI特有の文字の滲みや歪みによる誤読（例：「躍してた」➔「活躍してた」）を自然な日本語に自己修復する機能を導入しました。また、AIにセリフの順序ソートを任せず、物理的な吹き出し位置（bubblePosition）にのみ専念させることで、読む順を考慮するあまり位置判定を捻じ曲げていたバイアスを解消し、カメラと音声のテレコバグを根本解決しました。
- Introduced a multi-panel dialogue deduplication engine to automatically remove visual double-detection errors. / [Feature] コマを跨いで同一の話者とセリフが誤って重複検出された場合に、後方コマのデータを正本として残して不要データを削除する自動重複除去エンジン（Dedup Engine）を導入。

**v1.4.4 (2026-05-23)**
- Implemented text and pronunciation separation. The system now synthesizes audio using the AI-generated phonetic `pronunciation` field while keeping the original English spelling in the subtitles, realizing an ideal dual-structure. / [Feature] 「表示（text）と発音（pronunciation）の分離」機能を実装。AI解析時に字幕用の text とは別に音声合成用の pronunciation フィールドを生成し、VOICEVOXの音声合成に適用するように改善。これにより、画面の字幕は英語（「WEBTOON」など）のまま綺麗に表示され、音声は自然な日本語発音（「ウェブトーン」など）で喋る二重構造を実現しました。



**v1.4.3 (2026-05-23)**
- Added 'Webtoon' to the preset pronunciation dictionary to resolve the misreading issue where 'WEBTOON' was split-translated into 'ウェブTOON'. / [Fix] 英語発音補正辞書（`PRONUNCIATION_DICT`）に `'Webtoon': 'ウェブトーン'` を追加し、セリフ内の「WEBTOON」が「ウェブTOON」と分割して誤読される問題を修正。

**v1.4.2 (2026-05-22)**
- Added real-time pronunciation correction logs (`📖 [Pronunciation] "A" ➔ "B"`) in the frontend progress window and backend console to visually track and verify VOICEVOX word substitutions. / [Feature] VOICEVOX音声合成で辞書適用（発音補正）が行われた際、変換前後のセリフ変更履歴が進捗ログ画面（ターミナル風窓）とコンソールへリアルタイムに出力されるように改善。これにより、発音の補正プロセスを視覚的に追従・検証できるようになりました。
- Executed version release and complete environment backup protocols. / [Deploy] リリースと環境フルバックアップの一気通貫プロトコルを実行。

**v1.4.1 (2026-05-21)**
- Fixed an issue where the backup completion dialog was skipped in non-interactive sessions (such as AI-triggered runs) by forcing MessageBox with DefaultDesktopOnly options. / [Fix] 環境フルバックアップ完了時のダイアログ表示不具合の修正。AIエージェントなどの非対話型セッションからバックアップが起動された場合でも、デスクトップ上に完了通知ダイアログが必ずポップアップ表示されるように `backup_full.ps1` のセッション判定と表示処理を改善。

**v1.4.0 (2026-05-21)**
- Fixed the JSON parse error "Failed to extract metadata from AI response" by enforcing a strict JSON return format from Gemini API using the `responseMimeType: "application/json"` generation config. / [Fix] Gemini Vision OCRのパースエラーにより「AIの応答からメタデータを抽出できませんでした」と表示される問題を修正。`responseMimeType: "application/json"` を適用することで、Gemini APIの応答形式をJSONへ完全に強制・固定。
- Added PlayStation series entries (PS3, PS2, PS1, PS) to the preset pronunciation dictionary for correct audio vocalization like "Pre-Ste-Two". / [Improve] 発音補正辞書（`PRONUNCIATION_DICT`）にPlayStationシリーズ（`PS3`, `PS2`, `PS1`, `PS`）を追加し、PS2等の文字が音声合成で「プレステツー」と正しく発音されるように調整。
- Cleaned up redundant and unused duplicate `getGenerativeModel` invocation in `server.js`. / [Clean] `server.js` 内で重複して宣言されていた、未使用のモデル生成処理（`getGenerativeModel`）を削除。
- Executed version release and complete environment backup protocols. / [Deploy] リリースと環境フルバックアップの一気通貫プロトコルを実行。

**v1.3.8 (2026-05-21)**
- Introduced a preset pronunciation dictionary of ~450 words covering IT terms, conversation, and net slang for VOICEVOX synthesis to auto-correct dialogue and title-call audio. / [Feature] VOICEVOXの音声合成時の発音精度を向上させるため、IT用語、日常会話、ネットスラングなど約450ワードのプリセット発音辞書を導入。ダイアログおよびタイトルコールに自動適用されるように改善。
- Hardened the Vision OCR prompt (enforcing word-for-word transcriptions, forbidding reordering/summarization) and lowered Gemini API temperature to 0.1 to minimize AI paraphrasing and hallucinations. / [Improve] Vision OCRのプロンプトを厳格化（一字一句転写、語順変更・要約厳禁）し、さらにGemini API呼び出し時の温度パラメータ（temperature）を 0.1 に引き下げることで、AIによるセリフの勝手な言い換えやハルシネーションを抑制。

**v1.3.7 (2026-05-19)**
- Display VOICEVOX connection and API engine status badges during the video generation phase. / [Feature] 動画生成中画面にVOICEVOX接続状況とAPI種別（Gemini/OpenAI）のステータスバッジを表示するよう改善。
- Added a "Cancel Generation" button that immediately aborts the ongoing process, cleans up temporary server files, and returns to the drop screen. / [Feature] 生成途中の「中断」機能を実装。ボタン押下により、即座に生成処理を停止し、サーバー上の一時ファイル（ゴミ動画等）をクリーンアップしてドロップ画面に戻る仕様を追加。

**v1.3.6 (2026-05-18)**
- Executed automated deployment and backup process. / [Deploy] バックアップとデプロイの自動化処理を実行。

**v1.3.5 (2026-05-18)**
- Implemented Dual API Engine architecture. The system now automatically detects and routes requests to either Gemini or OpenAI based on the provided API key. / [Feature] Dual API Engine (Gemini & OpenAI) アーキテクチャを導入。APIキーを入力するだけで自動的にエンジンを認識しルーティングする機能を追加しました。
- Enhanced the frontend UI by adding a dedicated "Change API Key" button for on-the-fly engine switching without reloading, along with improved button tactile feedback. / [Improve] フロントエンドUIを改修。APIキーの再入力（切替）をリロード不要で行える専用の「⚙️ APIキーを変更」ボタンをUI画面上に追加し、ボタンの押下感を向上させました。
- Massively upgraded the AI prompt with a contextual self-verification routine to mitigate OpenAI's specific OCR weaknesses. Enforced strict right-to-left spatial extraction and prevented dialogue skipping. / [Improve] AIプロンプトの抜本的強化（自己検証機能の追加）。OpenAIモデル（gpt-4o）利用時に目立つ「漢字の誤認」や「読む順序の逆転」「読み飛ばし」を防ぐため、AIに前後の文脈からOCR結果を自己検証（補正）させる指示と、空間的な左右位置（right-to-left）の厳密な抽出ルールを導入しました。このルールはGeminiにも適用され、全体の解析精度がさらに向上しています。
- Updated README to detail the Dual API architecture and explicitly recommend Gemini due to its superior Japanese OCR accuracy. / [Docs] READMEを大幅にアップデートし、Dual APIアーキテクチャの解説と、Geminiをプライマリオプションとして推奨する理由（日本語OCR精度の優位性）を明記しました。

**v1.3.4 (2026-05-18)**
- Improved the Vite development server startup process in the batch launcher. Replaced hardcoded browser launch with `vite --open` to fix initial "Site not reached" errors. / [Fix] バッチファイル(`start_ai-voice-comic-maker.bat`)におけるVite開発サーバーの起動プロセスを改善。`vite --open`を利用してブラウザを自動で開くようにし、初期起動時の「サイトにアクセスできません」エラーを解消。

**v1.3.3 (2026-05-17)**
- Fixed a bug where `bubblePosition` was missing in the type definition, causing the camera to always default to the center. Adjusted panning offsets for right/left positions to be stronger and more asymmetrical, ensuring the camera reliably focuses on the dialogue bubbles. / [Fix] `bubblePosition`の型定義欠落により常に中央揃えになっていたバグを修正。右/左配置時のカメラパンオフセットを非対称かつ強力に調整し、吹き出し位置にカメラが確実に寄るよう改善。

**v1.3.2 (2026-05-17)**
- Reduced `topMargin` to 4.5% in image extraction and optimized `width`-based zoom with a safety cap to prevent character head clipping. / [Fix] コマ画像の頭部が切り取られる現象を修正するため、画像抽出の`topMargin`を6.5%から4.5%に縮小し、安全キャップを適用した`width`制約方式のズーム処理に最適化。

**v1.3.1 (2026-05-17)**
- Moved subtitles from bottom to top for better readability without overlapping comic characters. / [Improve] 字幕の表示位置を画面下部から画面上部へ移動し、漫画のキャラクターや絵に被らずセリフが読みやすくなるよう改善。表示アニメーションも上からのスライドインに変更しました。

**v1.3.0 (2026-05-17)**
- Implemented dialogue deduplication engine to automatically remove redundant AI outputs across panels. / [Feature] AI解析におけるセリフ重複検出・除去エンジン（Dedup Engine）を実装。Geminiが複数コマに同一のセリフを出力してしまった場合でも、後方の正しいコマのセリフだけを残して自動で重複を削除します。
- Implemented dynamic zoom and pan system based on panel aspect ratio to minimize black bars and enhance visual impact. / [Feature] 動的ズーム＆パンニングシステムを実装。コマのアスペクト比に応じて自動的にカメラのズーム倍率を最適化し、横長コマでも上下の黒枠を減らして迫力ある映像になるよう改善しました。
- Optimized camera pan offsets to keep characters in frame. / [Improve] ズーム時のカメラの初期・終端位置（left/center/right）のオフセットを動的ズーム倍率に合わせて最適化し、画面端の人物がフレームアウトしにくくなりました。

**v1.2.9 (2026-05-17)**
- Full deployment and backup procedure. / [Deploy] バージョンアップと展開環境のバックアップを統合

**v1.2.8 (2026-05-17)**
- Micro-adjusted speech speed by changing target from 0.14s to 0.15s per character. / [Fix] モーラ解析による速度正規化の基準値を1文字あたり0.14秒から0.15秒へ変更し、さらにほんの少しだけゆっくりになるよう微調整

**v1.2.7 (2026-05-17)**
- Slowed down the target speech speed for better intelligibility. / [Fix] 速度正規化エンジンの目標速度を1文字あたり0.11秒から0.14秒へ変更し、全体的に落ち着いたスピードに調整

**v1.2.6 (2026-05-17)**
- Implemented speed normalization engine using mora analysis to ensure consistent talking speeds across all voice models. / [Feature] audio_queryのモーラ(音素)データから実際の発話時間を算出し、全てのモデルで話すスピードを均一化する「速度正規化エンジン」を実装
- Enhanced emotion engine v2: 4-axis voice parameter adjustment (speed, pitch, intonation, volume) per emotion. / [Major] 感情表現エンジンv2: VOICEVOXの音声パラメータをspeed/pitch/intonation/volumeの4軸で感情ごとに調整するように強化
- Personality-based casting v2: AI now estimates character personality from appearance and assigns fitting voices. / [Major] 性格ベースキャスティングv2: Geminiがキャラの見た目からpersonality(cool/cute/energetic/calm/serious)を推定し、性格に合った声を割り当てるように改善
- Dynamic padding: silence between lines now varies based on punctuation and emotion. / [Improve] 動的パディング: セリフ末尾の句読点・感情に応じてセリフ間の「間」を自動調整
- Consolidated duplicate casting logic into single Casting v2 engine. / [Fix] キャスティングロジックの二重管理を解消し、analyze側のCasting v2に一元化
- Fixed hardcoded version in video outtro, now dynamically sourced from scriptData. / [Fix] アウトロのバージョン表記(v1.2.2)がハードコードされていた問題を修正し、scriptDataから動的に取得するように変更
- Dynamic speaker label colors for unknown character names via hash-based HSL generation. / [Improve] 話者名ラベルの色分けを動的生成に変更し、未知のキャラ名でもカラフルに表示
- Extended narrator detection patterns. / [Improve] ナレーション検出パターンを拡充（「語り手」「地の文」等にも対応）

**v1.2.5 (2026-05-17)**
- Titles copied to clipboard are now automatically wrapped in Japanese quotation marks (「」). / [Feature] タイトルをコピペする際、タイトルの前後に「」が自動で付くように修正

**v1.2.4 (2026-05-16)**
- Bugfix: Cleared previous progress-terminal logs when generating successive videos. / Bugfix: 連続して動画を生成する際に、進捗ターミナルに前回のログが残る不具合を修正
- Feature: Added a title-copy button and stopped using the filename as an automatic fallback title. / Feature: タイトルコピーボタンの実装、およびファイル名がそのままタイトルとしてフォールバックされる仕様の廃止

**v1.2.3 (2026-05-16)**
- Added immersive logging for Gemini analysis, casting, and timeline processes to frontend terminal. / [Feature] AIの解析プロセス、キャスティング、タイムライン構築などの詳細な内部ログを進捗画面へ出力する機能（エモいログ）を追加。
- Fixed out-of-order dialogue by forcing right-to-left sorting based on bubblePosition regardless of Gemini's array output order. / [Fix] コマ内のセリフが逆順（左→右）で生成される問題を解消するため、画像解析結果の `bubblePosition` を用いて強制的に右→左の順へソートするポスト処理を追加。
- Cleaned up unused legacy scripts and test environments for a cleaner project structure. / [Cleanup] 開発初期の不要なテストスクリプトや旧モジュールなどのゴミファイルを一掃し、プロジェクト構造を整理。

**v1.2.2 (2026-05-16)**
- Implemented procedural composition engine v2.0, dynamically generating infinite unique 8-bit BGMs across 7 emotional categories. / [Feature] プロシージャル作曲エンジンv2.0を実装。BGMの感情パターンを7種類に拡張し、スケール、コード進行、波形などをランダムに組み合わせることで毎回異なるBGMを生成するように変更。

**v1.2.1 (2026-05-16)**
- Fixed garbled text bug in batch launcher by completely rewriting it to pure ASCII. Added dynamic VOICEVOX installation path detection (PATH, Windows Registry, local folders) and robust winget fallback. / [Fix] バッチファイルの文字化けバグを修正。VOICEVOXの動的パス検出（PATH, レジストリ, ローカルフォルダ）を追加し、完全ASCII化により `cmd.exe` の動作を安定化。

**v1.2.0 (2026-05-16)**
- Replaced dummy logs with real backend process logging and polling in frontend UI. / [Feature] ターミナル風UIを、バックエンドのリアルタイムな処理状況（動画のエンコード状況含む）をそのままポーリングして表示する仕様に変更
- Increased BGM master gain to ensure proper audibility. / [Fix] BGMの音量制限を大幅に緩和（0.15 → 0.6）し、適度な聴取音量を確保。
- Redesigned video outtro credit with a dark banner and shadow for better visibility. / [Fix] クレジット表記のテキストシャドウと半透明黒バナーを追加し、背景画像と重なっても視認できるよう改善。

**v1.1.9 (2026-05-16)**
- [Fix] Gemini model list updated: removed deprecated 1.5 models, set `gemini-2.0-flash` as primary. / Geminiモデルリストを更新。廃止された1.5系を削除、`gemini-2.0-flash` をプライマリに設定。
- Fixed all "Nano Banana Pro" references to official name. / [Fix] 全箇所「Nano Banana Pro」の短縮呼称を正式名称に修正。
- [Docs] Zenith Protocol model list updated in README. / READMEのZenith Protocolモデルリストを更新。
- Added deploy-time model audit rule to AGENTS.md. / [Docs] AGENTS.mdにデプロイ時モデル監査ルールを追加。

**v1.1.8 (2026-05-16)**
- [Fix] Batch launcher rewritten to `start_ai-voice-comic-maker.bat` (English-only, matching ecosystem app pattern). / バッチファイルを英語専用に書き直し、他アプリと同一コード形式に統一。旧 `start_app.bat` を削除。
- [Feature] VOICEVOX Engine auto-detection + Remotion dependency check added to batch launcher. / バッチランチャーにVOICEVOXエンジン自動検出とRemotionの依存チェックを追加。

**v1.1.7 (2026-05-16)**
- Fixed SYSTEM_VERSION in App.jsx not being updated from 1.0.0. / [Fix] UIに表示されるバージョン番号（`SYSTEM_VERSION`）が `1.0.0` のまま更新されていなかった問題を修正。
- Removed demo site link and documented local-only requirement with technical rationale. / [Docs] デモサイトのリンクを削除し、ローカル実行専用である旨と理由（VOICEVOX・Remotionがローカル依存のため）を明記。
- Added one-click launch instructions via `start_ai-voice-comic-maker.bat`. / [Docs] `start_ai-voice-comic-maker.bat` によるワンクリック起動手順を追加。

**v1.1.6 (2026-05-15)**
- Added automatic credit insertion for Remotion and VOICEVOX at the video's outtro screen. / [Feature] 動画の最後（アウトロ画面）にRemotionとVOICEVOXのクレジット表記を自動挿入する機能を追加。
- Clarified third-party licenses for Remotion and VOICEVOX. / [Docs] サードパーティ・ライセンスに関する詳細を明記。
**v1.1.5 (2026-05-15)**
- Completely fixed README markdown structure and added the official demo site link. / [Docs] READMEのマークダウン構造を完全修正し、デモサイトのリンク (`https://furuyan1234.github.io/ai-voice-comic-maker/`) を正式に追記しました。

**v1.1.4 (2026-05-15)**
- Implemented automatic dynamic BGM generation based on the manga's overall emotional tone parsed by AI. / [Improve] 漫画の感情をAIが判定し、自動的にBGMのスケールとテンポを変更してリアルタイム生成する機能を実装。
- Massively updated README to include Terms of Use, Compliance details, and the AI Manga Creative Suite ecosystem. / [Docs] READMEを大幅にアップデートし、利用規約や法的遵守事項、AIまんがエコシステム一覧を追加。

**v1.1.0 (2026-05-15)**
- Implemented precise slicing for Super FURU format 4-koma images. / [Major] Super FURUフォーマットの4コマ漫画画像に対する正確なスライシング処理を実装（タイトル・フッターの自動トリミング）。
- Added dynamic camera panning based on speaker bubble position. / [Feature] 話者の位置に応じてカメラが左右にダイナミックにパンする機能を実装。

**v1.0.0 (Initial Release) / 初回公開版**
- [Feature] Initial release of the automatic video-generation pipeline integrating Gemini and VOICEVOX. / [Feature] GeminiとVOICEVOXを統合した自動動画生成パイプラインの初版リリース。


### Emergency stop / 緊急停止

The red top-right “緊急停止” is available during API connection checks, OCR/correction, pronunciation support, speech synthesis and video generation. Idle and stopped controls are disabled. A stop aborts the browser and upstream AI requests, prevents further fallback/correction and discards late results. It retains the entered key/settings and completed videos. Temporary session files are cleaned only after active work settles; another run receives its own pipeline lock. / 画面右上に固定した赤い「緊急停止」はAPI接続確認・OCRと校正・発音補助・音声合成・動画生成中に使え、待機中・停止済みは無効です。ブラウザーとAI上流通信を中断し、後続のモデル切替・校正と遅延結果の採用を止めます。入力キー・設定・完成済み動画は保持します。一時ファイルは実行終了後に削除し、再実行のロックは古い処理から保護します。

Cancellation does not guarantee that an API provider stops processing or billing for an already-started request. / 開始済みリクエストについて、API提供元での処理・課金停止は保証しません。

Initial empty API setup hides the emergency control and its reserved space; active requests and an opened/local workspace retain the normal stop control. / 初期のAPI未設定画面では表示せず、接続確認や作業が始まると右上に表示します。

- [model-selection] File selection and drag/drop use the currently selected OpenAI model. Live route labels follow explicit server trial/adoption events; existing fallback rules are unchanged. / ファイル選択・ドロップで現在のOpenAI選択モデルを送信します。実行中の試行・採用はサーバーの明示イベントへ対応し、既存フォールバックは維持します。
- [input-preservation] Keep the selected image for explicit retry after stopping, and show only one upper-right emergency-stop button while preserving progress. / 停止後も選択画像を保持して明示的に再実行でき、進捗を残して右上の緊急停止を1つに統一します。

## CLIP Drop / 習作・ベータ版

クリスタの .clip を SVG・PSD・PNG に変換するWindows用の習作です。 / An experimental Windows converter for Clip Studio Paint files.

- [GitHub](https://github.com/FURUYAN1234/clip-drop) · [note](https://note.com/happy_duck780/n/n8a38199a75db)

[AI Manga Creative Suite overview / AIまんが制作エコシステムの全体案内](https://note.com/happy_duck780/n/nbdf826604ce7)


### FURU Terminal Tidy / Windowsの補助窓を整理

Keep quiet helper consoles in the notification area while jobs continue. / 実行中の処理を止めずに、静かな補助窓を通知領域に収納できます。

[GitHub](https://github.com/FURUYAN1234/furu-terminal-tidy) · [Guide and experiment / 使い方と実験](https://note.com/happy_duck780/n/n77bd4ec04e70)
