# latex-docker

Docker を使った日本語対応 LaTeX 環境です。`uplatex` + `dvipdfmx` で日本語 PDF を生成します。

## 必要なもの

- Docker
- Docker Compose

## ディレクトリ構成

```
latex-docker/
├── Dockerfile          # texlive/texlive:latest + 日本語フォント
├── docker-compose.yml
├── Makefile
├── .latexmkrc          # latexmk 設定 (uplatex + dvipdfmx)
└── src/
    ├── main.tex        # メインのソースファイル
    └── .latexmkrc      # コンテナ内用の latexmk 設定
```

## 使い方

### PDF のビルド

```bash
make build
```

デフォルトは `src/main.tex` をコンパイルします。別のファイルを指定するには:

```bash
make build MAIN=yourfile
```

### 生成ファイルの削除

```bash
make clean
```

### コンテナのシェルに入る

```bash
make shell
```

## 技術スタック

| 項目 | 内容 |
|------|------|
| ベースイメージ | `texlive/texlive:latest` |
| LaTeX エンジン | `uplatex` |
| PDF 変換 | `dvipdfmx` |
| 参考文献 | `upbibtex` / `biber` |
| 索引 | `mendex` |
| 日本語フォント | IPAex フォント、Noto CJK フォント |
