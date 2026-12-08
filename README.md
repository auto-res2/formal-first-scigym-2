# formal-first-scigym-2

形式化ファーストの研究（SciGym、ver2）。SciGym-small の各問題で、反応を除いたモデルを、自前の推論サーバー（llama.cpp）で動かす LLM（Qwen3-0.6B-Q8_0）に 1 回だけ見せ、欠けている反応を答えさせ、公式の評価器で測った STE の平均が、論文（arXiv 2507.02083）の Table 1 の GPT-4.1-mini の値（0.6007）以下かを調べる。

| 置き場 | 中身 |
|---|---|
| `formal/claims.json` | 宣言 |
| `formal/execution.json` | 実行の設定（データ、推論サーバー、中継） |
| `src/scigym_once.py` | 各工程の関数（読み込み、プロンプトの作成、LLM の呼び出し、取り出し、評価指標の計算、集計） |
| `src/run_experiment.py` | 実験の入口。設定値を決めて、各工程の関数に渡す |
| `formal/lean/Theorems.lean`、`formal/lean/Values.lean` | 検証の結果（通った定理、Lean に渡された値） |
| [`report/report.pdf`](report/report.pdf) | 論文（1 ページ。文は、claims の説明の文と、検証の結果から、[`formal/write_report.py`](formal/write_report.py) が機械的に作る） |

検証機構は [formal-first-verification](https://github.com/auto-res2/formal-first-verification) にあり、workflow が commit を指定して使う。

## 結果（本番、1 回）

- 本番の run [47930920317](https://github.com/auto-res2/formal-first-scigym-2/actions/runs/47930920317)（ubicloud-standard-2、約 5 時間 31 分）、検証の run [47981314786](https://github.com/auto-res2/formal-first-scigym-2/actions/runs/47981314786)。実行する版は `4cd8e0c`、実験の前の宣言は `b15390d`。
- Lean に渡された STE の平均は 1.0000 で、0.6007 以下ではない。
- LLM の呼び出しは 137 回で、失敗した呼び出しは 0 回。LLM のレスポンスから取り出した出力 137 個のうち、空のものは 45 個。評価指標を計算できなかった出力は 137 個（STE は 1 とした）。
- 175 claims: 真 110、LLM as a judge の判定で真 6、偽 2（R065 と、それに頼る C07）、公理 46、検証不能 3、値が取れない 8（agent のログを使う R044、R152、R153、R156、R157 と、それに頼る C05、C12、C01）。
- R065（推論サーバーの最大メモリ使用量は、宣言した上限以下）: Lean に渡された値は 7101 MiB、宣言した上限は 4096 MiB。
