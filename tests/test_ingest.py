"""Testes da ingestão de anexos e sugestão de nome."""

import zipfile
from pathlib import Path

import pytest

from factory.api.routes import _ingest_constraint_file
from factory.ingest import (
    UnsafeArchiveError,
    classify_file,
    extract_text,
    safe_extract_zip,
)
from factory.orchestration.agents.registry import _suggest_name


def test_classify_file():
    assert classify_file("case.pptx") == "document"
    assert classify_file("case.docx") == "document"
    assert classify_file("notas.pdf") == "document"
    assert classify_file("app.py") == "document"       # código-fonte é texto extraível
    assert classify_file("index.tsx") == "document"
    assert classify_file("tela.png") == "image"
    assert classify_file("demo.mp4") == "video"
    assert classify_file("audio.mp3") == "audio"
    assert classify_file("bin.exe") == "other"


def test_extract_text_from_txt(tmp_path: Path):
    f = tmp_path / "bc.txt"
    f.write_text("Portal de férias para colaboradores.", encoding="utf-8")
    assert "férias" in extract_text(f)


def test_extract_binary_returns_note(tmp_path: Path):
    f = tmp_path / "imagem.png"
    f.write_bytes(b"\x89PNG\r\n")
    assert "referência" in extract_text(f).lower()


def test_suggest_name():
    bc = "Portal de reembolsos para acelerar aprovações e reduzir retrabalho no financeiro."
    name = _suggest_name(bc)
    assert name.startswith("Portal de reembolsos")
    assert len(name) <= 60


# ---- constraint_files: aceita código-fonte e ZIP -----------------------------
def test_extract_text_reads_code_file(tmp_path: Path):
    f = tmp_path / "util.py"
    f.write_text("def add(a, b):\n    return a + b\n", encoding="utf-8")
    assert "def add" in extract_text(f)


def test_safe_extract_zip_extracts_files(tmp_path: Path):
    zpath = tmp_path / "study.zip"
    with zipfile.ZipFile(zpath, "w") as zf:
        zf.writestr("app/main.py", "print('hi')")
        zf.writestr("README.md", "# Estudo")
    extracted = safe_extract_zip(zpath, tmp_path / "out")
    names = {p.name for p in extracted}
    assert names == {"main.py", "README.md"}
    assert (tmp_path / "out" / "app" / "main.py").read_text() == "print('hi')"


def test_safe_extract_zip_rejects_path_traversal(tmp_path: Path):
    zpath = tmp_path / "evil.zip"
    with zipfile.ZipFile(zpath, "w") as zf:
        zf.writestr("../escape.txt", "pwned")
    with pytest.raises(UnsafeArchiveError):
        safe_extract_zip(zpath, tmp_path / "out")
    assert not (tmp_path / "escape.txt").exists()  # nada escapou do destino


def test_safe_extract_zip_rejects_zip_bomb(tmp_path: Path):
    zpath = tmp_path / "bomb.zip"
    with zipfile.ZipFile(zpath, "w", zipfile.ZIP_DEFLATED) as zf:
        zf.writestr("big.txt", "A" * 2_000_000)  # 2 MB descomprimidos
    with pytest.raises(UnsafeArchiveError):
        safe_extract_zip(zpath, tmp_path / "out", max_total_bytes=100_000)


def test_ingest_constraint_file_zip_and_code(tmp_path: Path):
    code = tmp_path / "helper.py"
    code.write_text("def mul(a, b):\n    return a * b\n", encoding="utf-8")
    zpath = tmp_path / "sample.zip"
    with zipfile.ZipFile(zpath, "w") as zf:
        zf.writestr("src/app.js", "export const x = 1;")
        zf.writestr("notes.md", "# Contexto")
        zf.writestr("logo.png", b"\x89PNG\r\n")  # binário: persistido, mas sem texto
    texts: list[str] = []
    refs: list[str] = []
    _ingest_constraint_file(code, texts, refs)
    _ingest_constraint_file(zpath, texts, refs)
    joined = "\n".join(texts)
    assert "def mul" in joined
    assert "export const x = 1;" in joined and "# Contexto" in joined
    assert "logo.png" not in joined  # binário não entra no contexto
    assert any("sample.zip" in r for r in refs)
    assert (tmp_path / "sample_extracted" / "src" / "app.js").exists()


def test_ingest_constraint_file_handles_unsafe_zip_gracefully(tmp_path: Path):
    zpath = tmp_path / "evil.zip"
    with zipfile.ZipFile(zpath, "w") as zf:
        zf.writestr("../escape.txt", "pwned")
    texts: list[str] = []
    refs: list[str] = []
    _ingest_constraint_file(zpath, texts, refs)  # não deve levantar
    assert texts == []
    assert any("não extraído" in r for r in refs)  # registrado, sem quebrar o fluxo
