---
name: skill-navigator
description: 開発関連のタスクに着手する際、どのスキルをどの順で使うべきか判断するための入口スキル。使うべきスキルが自明でないときに最初に参照する。
---

# スキルナビゲーター: スキル選択の入口

## 目的

42スキルが揃っていても、どれをいつ使うかが分からなければ宝の持ち腐れとなる。
このスキルは「タスクを受け取ったとき、最初に何をすべきか」を素早く判定し、
必要なスキルだけを絞り込むための案内役である。

コンテキストウィンドウは有限。全スキルを読み込まず、本当に必要なものだけ参照することがパフォーマンスの鍵となる。

## 使うタイミング

- どのスキルを使えばよいか自明でないとき
- 複数スキルにまたがるタスクで、優先順位が不明なとき
- 新しいプロジェクト・フェーズに入ったとき
- ユーザーの要求が抽象的・曖昧で、まず整理が必要なとき

## フェーズ判定

以下の質問を順番に確認し、最初に「No」になったフェーズから開始する。

```
Q1. 作るものが決まっているか?
    → No: 【企画フェーズ】idea-generation / market-research から

Q2. 要件が文書化されているか?(ユーザーストーリー・受け入れ基準レベル)
    → No: 【要件フェーズ】requirements-definition から

Q3. 設計(アーキテクチャ・DB・API・画面)が決まっているか?
    → No: 【設計フェーズ】architecture-design 等から

Q4. タスクが分解されてサイズが半日〜2日に収まっているか?
    → No: 【計画フェーズ】estimation → task-breakdown から

Q5. 動くものがあるか?(実装が完了しているか)
    → No: 【実装フェーズ】implementation → testing から

Q6. 公開・本番運用が済んでいるか?
    → No: 【公開フェーズ】cicd-deployment → growth-launch から

Q7. ユーザー・収益・品質に問題が出ていないか?
    → No: 【改善フェーズ】症状ベースの対応表を参照
```

## タスク→スキル対応表

| タスクパターン | 推奨スキル列(左から順に) |
|---|---|
| 新しいサービス・アプリを作りたい | [[idea-generation]] → [[market-research]] → [[requirements-definition]] → [[mvp-development]] |
| 機能を追加したい | [[requirements-definition]](軽量) → [[codebase-exploration]] → [[detailed-design]] → [[task-breakdown]] → [[implementation]] → [[testing]] |
| バグを直したい | [[debugging]] → [[testing]] |
| コードの品質を上げたい | [[codebase-exploration]] → [[refactoring]] → [[testing]] → [[code-review]] |
| 公開・リリースしたい | [[legal-compliance]] → [[cicd-deployment]] → [[growth-launch]] |
| モバイルアプリを審査に出したい | [[legal-compliance]] → [[mobile-app-release]] → [[cicd-deployment]] |
| ユーザーを増やしたい | [[growth-launch]] → [[analytics-kpi]] → [[ux-research]] |
| セキュリティを強化したい | [[security]] → [[testing]] → [[code-review]] |
| パフォーマンスを改善したい | [[performance-optimization]] → [[monitoring-operations]] |
| DB・APIの設計をしたい | [[database-design]] / [[api-design]] → [[detailed-design]] |
| AI機能を組み込みたい | [[llm-integration]] → [[implementation]] → [[testing]] |
| 多言語対応したい | [[i18n-localization]] → [[implementation]] → [[testing]] |
| 見積もり・スケジュールを立てたい | [[requirements-definition]] → [[estimation]] → [[task-breakdown]] → [[project-management]] |
| 大規模化・サービス分割を検討したい | [[architecture-design]] → [[microservices]] → [[database-design]] |
| 個人開発を継続・完成させたい | [[solo-development]] → [[mvp-development]] → [[task-breakdown]] |

## 症状ベースの対応表

| 症状 | まず参照するスキル |
|---|---|
| 遅い・重い | [[performance-optimization]] |
| よく壊れる・デグレが多い | [[testing]] + [[refactoring]] |
| コードが読めない・怖くて触れない | [[codebase-exploration]] + [[refactoring]] |
| ユーザーが来ない | [[growth-launch]] + [[analytics-kpi]] |
| ユーザーが離脱する | [[ux-research]] + [[analytics-kpi]] |
| 儲からない | [[monetization]] + [[ux-research]] |
| 審査に落ちた | [[mobile-app-release]] |
| セキュリティ不安がある | [[security]] |
| 引き継げない・属人化している | [[session-handoff]] + [[documentation]] |
| 技術的負債が積み上がっている | [[refactoring]] + [[task-breakdown]] |
| スケールしない・インフラが不安 | [[non-functional-requirements]] + [[monitoring-operations]] |
| デプロイが怖い・手作業が多い | [[cicd-deployment]] + [[git-workflow]] |
| アクセシビリティ指摘を受けた | [[accessibility]] |
| KPIが見えない・計測できていない | [[analytics-kpi]] + [[monitoring-operations]] |

## どのタスクでも常に併用するもの

以下は特定フェーズに限らず、ほぼ常に有効なスキルである。

| スキル | 役割 |
|---|---|
| [[task-execution]] | 個々のタスクの進め方・完了判定の基準 |
| [[orchestration]] | サブエージェントへの委譲プロトコル |
| [[git-workflow]] | ブランチ・コミット・PR運用 |
| [[session-handoff]] | 長時間作業・引き継ぎ時のコンテキスト保存 |
| [[decision-making]] | 複数案から選ぶ場面での意思決定フレーム |

## 進め方

1. **タスクを一文で要約する**
   「〇〇が△△できるようにしたい」形式で言語化する。曖昧なまま進めない

2. **フェーズ判定を実行する**
   上記の Q1〜Q7 を順番に確認し、どのフェーズから始めるかを決める

3. **対応表からスキル列を選ぶ**
   タスクパターンが合致すれば列そのままを採用。複数パターンに重なる場合は、より上流のスキルから始める

4. **選んだスキルだけ読み込む**
   全42スキルを読み込まない。コンテキストを節約し、必要スキルを 3〜5 個に絞る

5. **症状が主訴の場合は症状ベースの対応表を使う**
   「遅い」「壊れる」「来ない」など、問題の症状から逆引きする

6. **迷ったら requirements-definition 的アプローチから始める**
   目的・完了条件・対象外を明確化する。それだけで次に読むべきスキルが見えてくることが多い

7. **実行に移る**
   スキルを読んだら必ず [[task-execution]] に従って実行する。読んで終わりにしない

## チェックリスト

- [ ] タスクを一文で言語化できているか
- [ ] フェーズ判定 Q1〜Q7 を通過したか
- [ ] 選んだスキルが 5 個以内に絞られているか
- [ ] 「常時併用スキル」のうち今回必要なものを確認したか
- [ ] 対応表にないタスクは「最も近いパターン」で代用しているか
- [ ] スキルを読んだ後、実際に手を動かしているか

## アンチパターン

- **スキルを参照せず我流で進める** — スキルには過去の失敗から得た判断基準が凝縮されている。スキップすると同じ落とし穴にはまる
- **関係ないスキルまで大量に読み込む** — コンテキストウィンドウを圧迫し、かえって判断が鈍くなる。必要なものだけ絞る
- **対応表にないタスクで思考停止する** — 完全一致を探さない。最も近いパターンを応用する。それでも迷ったら [[requirements-definition]] 的に目的・完了条件を言語化する
- **スキルを読んだだけで実行しない** — スキルはガイドであって成果物ではない。[[task-execution]] に従い必ず実行まで完遂する
- **フェーズ判定を飛ばして実装に飛び込む** — 要件や設計が曖昧なまま実装すると後戻りコストが高くなる
- **このスキル自体を何度も読み返す** — 一度フローを理解したら対応表だけ使えばよい

## モデル委譲ガイド

共通原則は [[orchestration]] を参照。

**このスキル自体は司令塔(メインモデル)が使うものであり、スキル選択の判断を委譲してはならない。**

スキルナビゲーターの役割はメタ判断(どのスキルをいつ使うか)であり、これは司令塔が担う最も重要な責務の一つ。サブエージェントに委譲すると、プロジェクト全体の文脈を失った判断になりやすい。

| 作業 | 担当 |
|---|---|
| フェーズ判定・スキル選択 | 司令塔(委譲しない) |
| 選んだスキルに基づく実作業 | サブエージェント(委譲する) |
| 成果物のレビュー・統合 | 司令塔 |

## 関連スキル

- [[orchestration]] — 委譲の共通プロトコル(全スキルの土台)
- [[task-execution]] — タスクの実行・完了判定
- [[session-handoff]] — セッションをまたぐ引き継ぎ
- [[decision-making]] — 複数案・トレードオフの意思決定
- [[requirements-definition]] — 目的・完了条件の言語化
- [[skill-authoring]] — スキルの新規作成・改善
- [[codebase-exploration]] — 既存コードベースの把握
- [[task-breakdown]] — タスク分解・サイズ調整
- [[project-management]] — プロジェクト全体の進捗管理
