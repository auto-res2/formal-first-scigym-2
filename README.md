# formal-first-scigym-2

形式化ファーストの研究（SciGym、ver2）。SciGym-small の各問題で、反応を除いたモデルを、自前の推論サーバー（llama.cpp）で動かす LLM（Qwen3-0.6B-Q8_0）に 1 回だけ見せ、欠けている反応を答えさせ、公式の評価器で測った STE の平均が、論文（arXiv 2507.02083）の Table 1 の GPT-4.1-mini の値（0.6007）以下かを調べる。

| 置き場 | 中身 |
|---|---|
| `formal/claims.json` | 宣言 |
| `formal/execution.json` | 実行の設定（データ、推論サーバー、中継） |
| `src/scigym_once.py` | 各工程の関数（読み込み、プロンプトの作成、LLM の呼び出し、取り出し、評価指標の計算、集計） |
| `src/run_experiment.py` | 実験の入口。設定値を決めて、各工程の関数に渡す |

検証機構は [formal-first-verification](https://github.com/auto-res2/formal-first-verification) にあり、workflow が commit を指定して使う。
