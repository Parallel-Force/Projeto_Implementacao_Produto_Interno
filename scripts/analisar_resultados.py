#!/usr/bin/env python3
"""Analise estatistica da Issue #7 (metodologia: docs/ANALISE_ESTATISTICA.md).

Uso: python3 scripts/analisar_resultados.py [csv ...] [--saida resultados/oficiais]

Sem argumentos, le resultados/oficiais/csv/*.csv. Cada CSV e uma maquina (nome no
arquivo: benchmark_<host>_<data>_<hora>.csv); maquinas nunca sao misturadas.
Usa so linhas com correto=1 e tempos validos. Para cada combinacao: n, media,
desvio-padrao amostral (n-1), IC de 95% (t de Student, n-1 g.l.), speedup sobre o
sequencial da MESMA maquina (razao das medias) e eficiencia E = S/P.
Saidas: <saida>/tabelas/<maquina>/*.csv|md e <saida>/graficos/<maquina>/*.png
"""
import argparse
import glob
import os
import re
import sys

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
import numpy as np
import pandas as pd
from scipy import stats

CHAVE = ["implementacao", "tamanho", "threads", "processos", "hospedeiros"]
ORDEM = {"sequencial": 0, "cache": 1, "openmp": 2, "openmpi": 3}
COLUNAS = CHAVE + ["repeticao", "tempo_leitura", "tempo_calculo", "tempo_escrita", "correto"]
TEMPOS = ["tempo_leitura", "tempo_calculo", "tempo_escrita"]


def maquina_do_arquivo(caminho):
    m = re.match(r"benchmark_(.+?)_\d{8}_\d{6}\.csv$", os.path.basename(caminho))
    return m.group(1) if m else os.path.splitext(os.path.basename(caminho))[0]


def rotulo(impl, thr, proc, hosp):
    if impl == "openmp":
        return f"openmp ({int(thr)} thr)"
    if impl == "openmpi":
        return f"openmpi ({int(proc)} proc/{int(hosp)} hosp)"
    return impl


def unidades(impl, thr, proc):
    """P usado na eficiencia; None quando nao se aplica (sequencial e cache)."""
    return {"openmp": thr, "openmpi": proc}.get(impl)


def carregar(arquivos):
    maquinas = {}
    for a in arquivos:
        d = pd.read_csv(a)
        faltam = set(COLUNAS) - set(d.columns)
        if faltam:
            sys.exit(f"ERRO: {a}: colunas ausentes {sorted(faltam)}")
        for c in TEMPOS:
            d[c] = pd.to_numeric(d[c], errors="coerce")
        maquinas.setdefault(maquina_do_arquivo(a), []).append(d)
    return {m: pd.concat(p, ignore_index=True) for m, p in maquinas.items()}


def validade(d):
    ok = (d.correto == 1) & np.isfinite(d[TEMPOS]).all(axis=1) & (d[TEMPOS] >= 0).all(axis=1)
    resumo = d.assign(valida=ok).groupby(CHAVE).agg(
        tentativas=("valida", "size"), validas=("valida", "sum"))
    resumo["reprovadas"] = resumo.tentativas - resumo.validas
    dup = d.duplicated(CHAVE + ["repeticao"]).sum()
    if dup:
        sys.exit(f"ERRO: {dup} tentativas duplicadas (o mesmo CSV foi passado duas vezes?)")
    return d[ok], resumo.reset_index()


def estatistica(d, coluna):
    linhas = []
    for chave, g in d.groupby(CHAVE):
        x = g[coluna].to_numpy()
        n = len(x)
        dp = x.std(ddof=1) if n > 1 else np.nan
        meia = stats.t.ppf(0.975, n - 1) * dp / np.sqrt(n) if n > 1 else np.nan
        linhas.append(dict(zip(CHAVE, chave), n=n, media=x.mean(), desvio_padrao=dp,
                           ic95_inf=x.mean() - meia, ic95_sup=x.mean() + meia, meia_largura=meia))
    t = pd.DataFrame(linhas)
    t["_o"] = t.implementacao.map(ORDEM)
    t = t.sort_values(["tamanho", "_o", "threads", "processos"]).drop(columns="_o")
    t["rotulo"] = [rotulo(r.implementacao, r.threads, r.processos, r.hospedeiros) for r in t.itertuples()]
    return t.reset_index(drop=True)


def com_speedup(t):
    """Speedup = media sequencial / media da variacao (razao das medias, nao media de razoes)."""
    base = t[t.implementacao == "sequencial"].set_index("tamanho")
    s, e, sic = [], [], []
    for r in t.itertuples():
        if r.tamanho not in base.index:
            s.append(np.nan); e.append(np.nan); sic.append(np.nan); continue
        b = base.loc[r.tamanho]
        sp = b.media / r.media
        # IC aproximado por propagacao (metodo delta), amostras independentes
        sic.append(sp * np.hypot(b.meia_largura / b.media, r.meia_largura / r.media))
        s.append(sp)
        p = unidades(r.implementacao, r.threads, r.processos)
        e.append(sp / p if p else np.nan)
    t = t.copy()
    t["speedup"], t["speedup_ic95"], t["eficiencia"] = s, sic, e
    return t


def md(t, colunas, nomes, fmt):
    out = "| " + " | ".join(nomes) + " |\n|" + "---|" * len(nomes) + "\n"
    for r in t.itertuples():
        out += "| " + " | ".join(f(getattr(r, c)) for c, f in zip(colunas, fmt)) + " |\n"
    return out


def num(x, casas=5):
    return "-" if pd.isna(x) else f"{x:.{casas}f}"


def tabelas(t, tl, te, resumo, pasta):
    os.makedirs(pasta, exist_ok=True)
    t.to_csv(f"{pasta}/estatistica_calculo.csv", index=False)
    tl.to_csv(f"{pasta}/estatistica_leitura.csv", index=False)
    te.to_csv(f"{pasta}/estatistica_escrita.csv", index=False)
    resumo.to_csv(f"{pasta}/validade_tentativas.csv", index=False)
    principal = md(t, ["tamanho", "rotulo", "n", "media", "desvio_padrao", "ic95_inf", "ic95_sup",
                       "speedup", "eficiencia"],
                   ["Tamanho", "Variação", "n", "Média (s)", "Desvio-padrão (s)", "IC95 inf (s)",
                    "IC95 sup (s)", "Speedup", "Eficiência"],
                   [lambda x: f"{int(x)}×{int(x)}", str, str, num, num, num, num,
                    lambda x: num(x, 3), lambda x: "-" if pd.isna(x) else f"{x*100:.1f}%"])
    open(f"{pasta}/tabela_resultados.md", "w").write(principal)
    comp = md(pd.merge(tl, te, on=CHAVE + ["rotulo"], suffixes=("_l", "_e")),
              ["tamanho", "rotulo", "media_l", "ic95_inf_l", "ic95_sup_l", "media_e", "ic95_inf_e", "ic95_sup_e"],
              ["Tamanho", "Variação", "Leitura (s)", "IC inf", "IC sup", "Escrita (s)", "IC inf", "IC sup"],
              [lambda x: f"{int(x)}×{int(x)}", str] + [lambda x: num(x, 5)] * 6)
    open(f"{pasta}/tabela_leitura_escrita.md", "w").write(comp)
    return principal


def barras(ax, t, valor, erro, tams, rotulos):
    larg = 0.8 / len(rotulos)
    for i, r in enumerate(rotulos):
        s = t[t.rotulo == r].set_index("tamanho")
        ax.bar(np.arange(len(tams)) + i * larg, [s[valor].get(k, np.nan) for k in tams], larg,
               yerr=None if erro is None else [s[erro].get(k, np.nan) for k in tams],
               capsize=2, label=r)
    ax.set_xticks(np.arange(len(tams)) + larg * (len(rotulos) - 1) / 2)
    ax.set_xticklabels([f"{k}×{k}" for k in tams])
    ax.grid(axis="y", alpha=.3)
    ax.legend(fontsize=8)


def salvar(fig, caminho):
    fig.tight_layout(); fig.savefig(caminho, dpi=150); plt.close(fig)


def graficos(t, pasta, maq):
    os.makedirs(pasta, exist_ok=True)
    tams = sorted(t.tamanho.unique())
    todos = list(dict.fromkeys(t.rotulo))

    def grupo(impls, extra=None):
        s = t[t.implementacao.isin(impls)]
        return s, list(dict.fromkeys(s.rotulo))

    # 1) tempo medio de todas as variacoes, com IC95
    fig, ax = plt.subplots(figsize=(10, 5))
    barras(ax, t, "media", "meia_largura", tams, todos)
    ax.set_yscale("log"); ax.set_ylabel("tempo de cálculo (s, escala log)")
    ax.set_title(f"Tempo médio de cálculo com IC 95% — {maq}")
    salvar(fig, f"{pasta}/1_tempo_medio.png")

    # 2) OpenMP por numero de threads
    omp = t[t.implementacao == "openmp"]
    if not omp.empty:
        fig, ax = plt.subplots(figsize=(7, 5))
        for k in tams:
            s = omp[omp.tamanho == k].sort_values("threads")
            ax.errorbar(s.threads, s.media, yerr=s.meia_largura, marker="o", capsize=3, label=f"{k}×{k}")
        ax.set_xticks(sorted(omp.threads.unique())); ax.set_yscale("log")
        ax.set_xlabel("threads"); ax.set_ylabel("tempo de cálculo (s, escala log)")
        ax.set_title(f"OpenMP: tempo × threads — {maq}"); ax.legend(); ax.grid(alpha=.3)
        salvar(fig, f"{pasta}/2_openmp_threads.png")

    # 3) sequencial x cache, 4) sequencial x openmpi
    for nome, impl in (("3_sequencial_vs_cache", "cache"), ("4_sequencial_vs_openmpi", "openmpi")):
        s, r = grupo(["sequencial", impl])
        if impl in set(s.implementacao):
            fig, ax = plt.subplots(figsize=(8, 5))
            barras(ax, s, "media", "meia_largura", tams, r)
            ax.set_ylabel("tempo de cálculo (s)"); ax.set_title(f"Sequencial × {impl} (IC 95%) — {maq}")
            salvar(fig, f"{pasta}/{nome}.png")

    # 5) speedup, 6) eficiencia
    sp = t[(t.implementacao != "sequencial") & t.speedup.notna()]
    if not sp.empty:
        fig, ax = plt.subplots(figsize=(10, 5))
        barras(ax, sp, "speedup", "speedup_ic95", tams, list(dict.fromkeys(sp.rotulo)))
        ax.axhline(1, color="k", ls="--", lw=1)
        ax.set_ylabel("speedup (T_seq / T_impl)"); ax.set_title(f"Speedup sobre o sequencial — {maq}")
        salvar(fig, f"{pasta}/5_speedup.png")
    ef = t[t.eficiencia.notna() & ~((t.implementacao == "openmp") & (t.threads == 1))]
    if not ef.empty:
        fig, ax = plt.subplots(figsize=(9, 5))
        e = ef.assign(eficiencia=ef.eficiencia * 100)
        barras(ax, e, "eficiencia", None, tams, list(dict.fromkeys(e.rotulo)))
        ax.axhline(100, color="k", ls="--", lw=1)
        ax.set_ylabel("eficiência paralela (%)"); ax.set_title(f"Eficiência E = S/P — {maq}")
        salvar(fig, f"{pasta}/6_eficiencia.png")


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawTextHelpFormatter)
    ap.add_argument("csv", nargs="*")
    ap.add_argument("--saida", default="resultados/oficiais")
    ap.add_argument("--minimo", type=int, default=35)
    a = ap.parse_args()

    arquivos = a.csv or sorted(glob.glob("resultados/oficiais/csv/*.csv"))
    if not arquivos:
        sys.exit("ERRO: nenhum CSV encontrado (resultados/oficiais/csv/*.csv)")

    falhou = False
    for maq, bruto in carregar(arquivos).items():
        print(f"\n===== {maq} =====")
        d, resumo = validade(bruto)
        for r in resumo.itertuples():
            if r.validas < a.minimo:
                print(f"ERRO: {r.implementacao} n={r.tamanho} thr={r.threads}: só {r.validas} válidas (mín. {a.minimo})")
                falhou = True
        print(f"tentativas: {len(bruto)} | válidas: {len(d)} | reprovadas: {len(bruto) - len(d)}")
        t = com_speedup(estatistica(d, "tempo_calculo"))
        tl, te = estatistica(d, "tempo_leitura"), estatistica(d, "tempo_escrita")
        print(tabelas(t, tl, te, resumo, f"{a.saida}/tabelas/{maq}"))
        graficos(t, f"{a.saida}/graficos/{maq}", maq)
        print(f"-> {a.saida}/tabelas/{maq}/ e {a.saida}/graficos/{maq}/")
    sys.exit(1 if falhou else 0)


if __name__ == "__main__":
    main()
