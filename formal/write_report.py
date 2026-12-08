"""スキーマ（claims.json、検証の結果を含む）から、1 ページの論文（report/report.tex）を書き出す。

実験設定は、工程ごとの claims の説明の文。結果は、Lean に渡された値と、判定。文を書き足さない。
使い方: python formal/write_report.py <スキーマを置いた commit> <実験の run> <検証の run>
"""
import json
import re
import sys
from fractions import Fraction
from pathlib import Path

FORMAL = Path(__file__).parent
REPOSITORY_URL = "https://github.com/auto-res2/formal-first-scigym-2"
TITLE = "SciGym-small での Qwen3-0.6B の STE の平均：実験設定、結果、検証"

commit, experiment_run, verification_run = sys.argv[1:]
schema_text = (FORMAL / "claims.json").read_text(encoding="utf-8")
schema = json.loads(schema_text)
claims = {claim["id"]: claim for claim in schema["claims"]}
values = {name: variable["verified"]["value"] for name, variable in schema["variables"].items() if variable.get("verified")}
lines_of_schema = schema_text.splitlines()


def tex(text: str) -> str:
    """文を LaTeX に直す。URL と、長い名前は、途中で折り返せるようにする。"""
    parts = []
    for piece in re.split(r"(https?://[^\s）、。]+|[A-Za-z_][A-Za-z0-9_]*(?:\.[A-Za-z_][A-Za-z0-9_]*)+)", text):
        if re.fullmatch(r"https?://\S+", piece):
            parts.append(f"\\url{{{piece}}}")
        elif re.fullmatch(r"[A-Za-z_][A-Za-z0-9_]*(?:\.[A-Za-z_][A-Za-z0-9_]*)+", piece):
            parts.append(f"\\path{{{piece}}}")
        else:
            for old, new in [("\\", "\\textbackslash{}"), ("&", "\\&"), ("%", "\\%"), ("#", "\\#"), ("_", "\\_"), ("~", "\\textasciitilde{}"),
                             ("<", "$<$"), (">", "$>$"), ("≤", "$\\le$"), ("θ", "$\\theta$"), ("…", "\\ldots{}"), ("⁻⁹", "$^{-9}$")]:
                piece = piece.replace(old, new)
            parts.append(piece)
    return "".join(parts)


def cid(identifier: str) -> str:
    line = next(n for n, text in enumerate(lines_of_schema, 1) if text.strip() == f'"id": "{identifier}",')
    return f"\\cid{{{identifier}}}{{{line}}}"


def verdict(claim: dict) -> str:
    """判定。LLM as a judge の行と、公理の行は、その旨を書く。"""
    result = claim["result"]
    if result["status"] in ("axiom", "unverifiable"):
        return "公理（検証不能）" if result["status"] == "unverifiable" else "公理（AIRAS の仕組み）"
    if result["status"] == "unverified":
        return "値が取れない"
    if result["status"] == "inconclusive":
        return "判定が付かない"
    return ("LLM as a judge の判定で、" if result["status"] == "judged" else "") + result["verdict"]


def children(identifier: str) -> list[dict]:
    return [claim for claim in schema["claims"] if claim["parent"] == identifier]


def step_verdict(claim: dict) -> str:
    """工程の claim の判定と、真でない条件の ID。"""
    not_true = [child["id"] for child in children(claim["id"]) if verdict(child) in ("偽", "値が取れない", "判定が付かない", "LLM as a judge の判定で、偽")]
    return verdict(claim) + ("。真でない条件は " + "、".join(not_true) if not_true else "")


def first_sentence(claim: dict) -> str:
    return claim["explanation"].split("\n")[0]


def decimal(value) -> str:
    return f"{float(Fraction(value)):.4f}"


steps = [claim for claim in schema["claims"] if claim["parent"] == schema["main_claim"]]
setting = "\n".join(f"\\item {cid(claim['id'])}{tex(first_sentence(claim))}〔{step_verdict(claim)}〕" for claim in steps)

exchange, submission = values.get("llmExchangeCheck"), values.get("submissionCheck")
flags, truncated = values.get("submissionEvaluatedFlags"), values.get("responseTruncatedFlags")
results = []
if "outputMeanError" in values:
    results.append(f"Lean に渡された STE の平均 & {decimal(values['outputMeanError'])} \\\\")
if "literatureCheck" in values:
    results.append(f"Lean に渡された、文献の記載の値 & {decimal(values['literatureCheck']['value'])} \\\\")
if exchange:
    results.append(f"Lean に渡された LLM の呼び出しの数（うち、失敗した呼び出しの数） & {exchange['requestCount']}（{exchange['failedCount']}） \\\\")
if truncated is not None:
    results.append("Lean に渡された、推論サーバーがコンテキスト長に達して生成を打ち切ったレスポンスの数（状態が 200 のレスポンスの数） & "
                   f"{sum(truncated)}（{len(truncated)}） \\\\")
if submission:
    results.append(f"Lean に渡された、LLM のレスポンスから取り出した出力の数（うち、空のものの数） & {submission['submissionCount']}（{submission['emptyCount']}） \\\\")
if flags is not None:
    results.append(f"Lean に渡された、評価指標を計算できなかった出力の数（STE は 1 とした） & {flags.count(False)} \\\\")

main = claims[schema["main_claim"]]
counts: dict[str, int] = {}
for claim in schema["claims"]:
    counts[verdict(claim)] = counts.get(verdict(claim), 0) + 1
count_text = "、".join(f"{name} {count}" for name, count in counts.items())
not_true_rows = [claim for claim in schema["claims"] if claim["id"].startswith("R") and verdict(claim) in ("偽", "LLM as a judge の判定で、偽", "判定が付かない")]
unverified_rows = [claim["id"] for claim in schema["claims"] if claim["id"].startswith("R") and verdict(claim) == "値が取れない"]


def passed_values(claim: dict) -> str:
    """その条件の式が受け取る変数のうち、Lean に渡された値が 1 つの数か文字列のもの。変数の意味と一緒に書く。"""
    names = re.findall(r"\((\w+) : [^)]*\)", claim["proposition"].split(":=")[0])
    parts = [f"{schema['variables'][name]['meaning']}は {values[name]}" for name in names if isinstance(values.get(name), (int, str))]
    # 式が比べる宣言の欄（declaredX.欄）は、その工程の宣言の Lean から値を引く
    declared = next(declaration["lean"] for declaration in schema["declarations"] if declaration["id"] == claim["parent"])
    for field in re.findall(r"declared\w+\.(\w+)", claim["proposition"].split(":=")[1]):
        found = re.search(rf"\b{field} := ([^,}}\n]+)", declared)
        if found:
            parts.append(f"宣言の {field} は {found.group(1).strip()}")
    return "。Lean に渡された値: " + "、".join(parts) if parts else ""


false_items = "\n".join(f"\\item {cid(claim['id'])}{tex(first_sentence(claim))}〔{verdict(claim)}{tex(passed_values(claim))}〕" for claim in not_true_rows)
unverified_names = sorted({name for claim in schema["claims"] for name in re.findall(r"(\w+)（Command", claim["result"].get("reason", ""))})
false_block = "\\begin{itemize}\n" + false_items + "\n\\end{itemize}" if not_true_rows else ""
result_rows = "\n".join(results)

document = f"""\\documentclass[9pt,a4paper]{{ltjsarticle}}
\\usepackage[top=12mm,bottom=12mm,left=14mm,right=14mm]{{geometry}}
\\usepackage{{booktabs}}
\\usepackage[hidelinks]{{hyperref}}
\\usepackage{{enumitem}}
\\setlist{{nosep,leftmargin=1.2em}}
% 各文の元になった claims の ID。スキーマ（claims.json、検証の結果を含む commit）の、その claim の行へリンクする
\\newcommand{{\\schemaurl}}{{{REPOSITORY_URL}/blob/{commit}/formal/claims.json}}
\\newcommand{{\\cid}}[2]{{\\textsuperscript{{\\textsf{{\\scriptsize[\\href{{\\schemaurl\\#L#2}}{{#1}}]}}}}}}
\\pagestyle{{empty}}
\\sloppy
\\renewcommand{{\\baselinestretch}}{{0.92}}
\\begin{{document}}
\\begin{{center}}
{{\\large\\bfseries {tex(TITLE)}}}\\\\[0.5mm]
{{\\small auto-res2}}
\\end{{center}}
\\vspace{{-2mm}}
{{\\small
この文書の文は、Lean で書いた claims の説明の文と、検証の結果から、機械的に作ったものである。文の前の番号は claims の ID で、スキーマの中のその claim へのリンクである。〔〕の中は、検証の結果である。

\\paragraph{{入力}}{tex(schema["instruction"])}

\\paragraph{{実験設定}}工程ごとの claims である。どの文も、共通の補題（L01）と、その工程の条件（R）が、すべて成り立つことを指す。
\\begin{{itemize}}
{setting}
\\end{{itemize}}

\\paragraph{{結果}}実験は、1 回だけ実行した（\\href{{{REPOSITORY_URL}/actions/runs/{experiment_run}}}{{実験の run}}、\\href{{{REPOSITORY_URL}/actions/runs/{verification_run}}}{{検証の run}}）。

\\begin{{center}}
\\begin{{tabular}}{{lr}}
\\toprule
{result_rows}
\\bottomrule
\\end{{tabular}}
\\end{{center}}

{cid(main["id"])}{tex(first_sentence(main))}〔{step_verdict(main)}〕

\\paragraph{{検証}}claims は {len(schema["claims"])} 個で、{count_text} である。{"値が取れない条件は、" + "、".join(unverified_rows) + " である（取れなかった値は " + "、".join(unverified_names) + "。agent のログのブランチが無い）。" if unverified_rows else ""}{"真でない条件は、次のとおりである。" if not_true_rows else "偽の条件は無い。"}
{false_block}
}}
\\end{{document}}
"""
report = FORMAL.parent / "report"
report.mkdir(exist_ok=True)
(report / "report.tex").write_text(document, encoding="utf-8")
