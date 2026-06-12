# claude-skills

システム開発・アプリ開発・個人開発を、企画からマネタイズ・運用まで一気通貫でカバーする Claude Code 用の汎用スキル集(全42スキル)。
ドメイン知識のスキルに加えて、優秀なエンジニアの「仕事の進め方」(タスク遂行・意思決定・引き継ぎ)もスキル化しており、どのモデルが司令塔でも同じ品質でタスクを進められることを目指している。

すべてのスキルに共通する設計思想:

1. **司令塔と実働の分離** — メインモデル(司令塔)は判断・分解・レビューに徹し、定型作業は Agent tool でサブエージェントに委譲してトークン消費を抑える。共通プロトコルは [orchestration](skills/orchestration/SKILL.md) に定義。特定のモデル名には依存せず、「最上位モデルが司令塔、下位モデルが実働」という相対的な原則で書かれている
2. **成果物テンプレート付き** — 各スキルは手順だけでなく、そのまま使える成果物テンプレートとチェックリストを持つ
3. **エージェント委譲を前提とした粒度** — 設計書やタスク定義は「サブエージェントに渡して迷わず実装できるか」を基準にしている

## スキル一覧

### 土台(仕事の進め方)

| スキル | 内容 |
|---|---|
| [orchestration](skills/orchestration/SKILL.md) | モデル委譲プロトコル。司令塔/上級/中堅/軽作業の役割分担、委譲プロンプトの書き方、並列化パターン |
| [skill-navigator](skills/skill-navigator/SKILL.md) | スキルルーター。タスク→スキル対応表、フェーズ判定、症状ベースの逆引き |
| [task-execution](skills/task-execution/SKILL.md) | タスク遂行プロトコル。依頼の解釈、聞くべきこと/決めてよいことの判断、検証してから完了報告 |
| [decision-making](skills/decision-making/SKILL.md) | 技術的意思決定。可逆/不可逆の区別、トレードオフ表、調査の打ち切り基準 |
| [codebase-exploration](skills/codebase-exploration/SKILL.md) | コードベース理解。読む順序、規約の帰納、並列調査、変更前の影響調査 |
| [session-handoff](skills/session-handoff/SKILL.md) | 引き継ぎ・状態永続化。progress.md運用、引き継ぎ文書、セッションをまたぐ再開手順 |

### 企画・ビジネス

| スキル | 内容 |
|---|---|
| [idea-generation](skills/idea-generation/SKILL.md) | 企画発案。課題起点のアイデア出し、エレベーターピッチ、アイデア評価マトリクス |
| [market-research](skills/market-research/SKILL.md) | 市場・競合調査。TAM/SAM/SOM、競合分析表、レビューからの不満採掘、参入判断 |
| [monetization](skills/monetization/SKILL.md) | マネタイズ。収益モデル選択、freemiumの線引き、価値ベース価格設定、収益シミュレーション |
| [growth-launch](skills/growth-launch/SKILL.md) | ローンチ・集客。Product Hunt等のチャネル、AARRRファネル、繰り返しローンチ |
| [legal-compliance](skills/legal-compliance/SKILL.md) | 法務。利用規約・プライバシーポリシー・特商法表記・OSSライセンス(※法的助言ではない) |
| [solo-development](skills/solo-development/SKILL.md) | 個人開発の進め方。完成させる技術、時間・モチベーション管理、運用コスト最小化、損切り基準 |
| [ux-research](skills/ux-research/SKILL.md) | UXリサーチ。ユーザーインタビュー(The Mom Test)、ユーザビリティテスト、プロトタイプ検証 |
| [analytics-kpi](skills/analytics-kpi/SKILL.md) | データ分析・KPI。北極星指標、KPIツリー、イベント設計、A/Bテスト |

### 上流工程

| スキル | 内容 |
|---|---|
| [requirements-definition](skills/requirements-definition/SKILL.md) | 要件定義。ユーザーストーリー、MoSCoW優先順位、受け入れ基準、やらないことリスト |
| [non-functional-requirements](skills/non-functional-requirements/SKILL.md) | 非機能要件。性能・可用性・セキュリティ・運用の目標値と測定方法 |
| [screen-design](skills/screen-design/SKILL.md) | 画面設計。画面一覧・遷移図・項目定義・5状態(空/ローディング/エラー/成功/権限なし)の網羅 |
| [architecture-design](skills/architecture-design/SKILL.md) | 基本設計。アーキテクチャスタイル選定、技術選定基準、データモデル、ADR |
| [detailed-design](skills/detailed-design/SKILL.md) | 詳細設計。モジュール分割、インターフェース定義、シーケンス、エラー設計 |
| [database-design](skills/database-design/SKILL.md) | DB設計。ER図、正規化、制約・インデックス設計、ID設計、マイグレーション運用 |
| [api-design](skills/api-design/SKILL.md) | API設計。リソース指向、エラーレスポンス規約、バージョニング、スキーマファースト |

### 実装・品質

| スキル | 内容 |
|---|---|
| [implementation](skills/implementation/SKILL.md) | 実装。既存パターン準拠、小さいコミット、エラーハンドリング、並列実装の分割方法 |
| [testing](skills/testing/SKILL.md) | テスト戦略。テストピラミッド、単体(境界値・モック方針)、結合、E2E(フレーキー対策) |
| [code-review](skills/code-review/SKILL.md) | コードレビュー。観点の優先順位、must/should/nits、AI多視点レビュー |
| [debugging](skills/debugging/SKILL.md) | デバッグ。再現手順の確立、仮説検証、二分探索、思い込みを疑うチェックリスト |
| [refactoring](skills/refactoring/SKILL.md) | リファクタリング。特性テスト、小さいステップ、技術的負債登録簿、ストラングラーフィグ |
| [security](skills/security/SKILL.md) | セキュリティ。認可漏れ(IDOR)対策、インジェクション対策、秘密情報管理、OWASP Top 10 |
| [performance-optimization](skills/performance-optimization/SKILL.md) | 性能改善。計測ファースト、N+1等の定番ボトルネック、キャッシュ設計、前後比較 |
| [accessibility](skills/accessibility/SKILL.md) | アクセシビリティ。セマンティックHTML、コントラスト、キーボード操作、3層テスト |
| [i18n-localization](skills/i18n-localization/SKILL.md) | 国際化。文字列外部化、複数形・フォーマット対応、翻訳ワークフロー |
| [llm-integration](skills/llm-integration/SKILL.md) | LLM機能組み込み。プロンプト設計、評価(eval)、コスト管理、プロンプトインジェクション対策 |

### 運用・デリバリー

| スキル | 内容 |
|---|---|
| [cicd-deployment](skills/cicd-deployment/SKILL.md) | CI/CD。パイプライン設計、環境分離、ロールバック、セマンティックバージョニング |
| [monitoring-operations](skills/monitoring-operations/SKILL.md) | 運用・監視。観測性の3本柱、アラート設計、障害対応フロー、ポストモーテム |
| [git-workflow](skills/git-workflow/SKILL.md) | Git運用。ブランチ戦略の選択、コミット規約、PR運用、エージェント並列開発のworktree運用 |
| [documentation](skills/documentation/SKILL.md) | ドキュメント。README/CLAUDE.md/ADR/ランブックの書き分け、鮮度管理 |
| [mobile-app-release](skills/mobile-app-release/SKILL.md) | モバイルリリース。ストア申請、審査ガイドラインの地雷、リジェクト対応、段階的ロールアウト |

### プロジェクト運営

| スキル | 内容 |
|---|---|
| [project-management](skills/project-management/SKILL.md) | プロジェクト管理。マイルストーン、リスク登録簿、進捗可視化、変更管理 |
| [estimation](skills/estimation/SKILL.md) | 見積もり。三点見積もり、不確実性コーン、バッファの置き方、前提の文書化 |
| [task-breakdown](skills/task-breakdown/SKILL.md) | タスク分解。縦切り原則、半日〜2日サイズ、エージェント並列委譲を見据えた分割 |

### 進め方・アーキテクチャ戦略

| スキル | 内容 |
|---|---|
| [mvp-development](skills/mvp-development/SKILL.md) | MVP開発。コア価値の特定、最初から丁寧に作るもの/後回しでよいものの判断基準 |
| [microservices](skills/microservices/SKILL.md) | マイクロサービス。採用判断(Monolith First)、サービス境界、Saga、観測性 |

### スキル管理

| スキル | 内容 |
|---|---|
| [skill-authoring](skills/skill-authoring/SKILL.md) | SKILL.md新規作成・改善のメタスキル。description設計、統一セクション構成、バリデーション、発動テスト |

## 典型的な使い方の流れ

```
【企画】 idea-generation → market-research → monetization
              │   (ユーザーの声を聞く: ux-research)
              ↓
【要件】 requirements-definition ──┬─→ screen-design(a11yは accessibility)
              │                    └─→ non-functional-requirements
              ↓
【設計】 architecture-design → database-design / api-design / detailed-design
              │        ├─ (必要な場合のみ) microservices
              │        └─ (AI機能を入れるなら) llm-integration
              ↓
【計画】 estimation → task-breakdown
              ↓
【実装】 implementation ⇄ testing → code-review
              │   (随時: debugging / refactoring / security / performance-optimization)
              │   (多言語なら i18n-localization)
              ↓
【公開】 cicd-deployment → growth-launch → monitoring-operations
              │      ├─ 公開前に legal-compliance を確認
              │      ├─ アプリなら mobile-app-release
              │      └─ 計測は analytics-kpi
              ↓
         フィードバック(ux-research / analytics-kpi)
              → 次イテレーション(mvp-development の段階的リリース)

横断: skill-navigator(入口) / task-execution(進め方) / orchestration(委譲) /
      decision-making / codebase-exploration / session-handoff /
      project-management / git-workflow / documentation / skill-authoring /
      solo-development(個人開発の場合)
```

## インストール

プロジェクト単位で使う場合(リポジトリの `.claude/skills/` に配置):

```bash
cp -r skills/* /path/to/your-project/.claude/skills/
```

全プロジェクト共通で使う場合(個人設定に配置):

```bash
cp -r skills/* ~/.claude/skills/
```

シンボリックリンクにしておくと、このリポジトリの更新がそのまま反映される:

```bash
for d in skills/*/; do ln -s "$(pwd)/$d" ~/.claude/skills/"$(basename "$d")"; done
```

## スキルの書式

各スキルは `skills/<name>/SKILL.md` の1ファイル構成。YAML frontmatter(`name` / `description`)+ 本文で、
[Agent Skills 仕様](https://agentskills.io/specification) に準拠している。
本文中の `[[skill-name]]` は本リポジトリ内の関連スキルへの参照。
