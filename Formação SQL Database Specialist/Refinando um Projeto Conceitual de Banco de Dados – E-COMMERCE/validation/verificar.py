"""Verificação estática do formato adotado pelo projeto. Execute com Python 3.12."""
import re
import struct
import zlib
from pathlib import Path
from xml.etree import ElementTree as ET

ROOT = Path(__file__).absolute().parents[1]
if not __debug__:
    raise RuntimeError("Execute sem -O para habilitar as verificações.")


def inspect_path(p):
    assert p.is_relative_to(ROOT)
    for q in (p, *p.parents):
        assert not q.is_symlink() and not q.is_junction(), q
        if q == ROOT:
            break
    assert p.resolve().is_relative_to(ROOT.resolve()), p


def read(name):
    p = ROOT / name
    inspect_path(p)
    return p.read_text(encoding="utf-8")


def inspect_tree(folder):
    inspect_path(folder)
    for p in folder.iterdir():
        inspect_path(p)
        if p.is_dir():
            yield from inspect_tree(p)
        else:
            assert p.stat().st_size, p
            yield p


links = 0
files = list(inspect_tree(ROOT))
for page in files:
    if page.suffix == ".md":
        for url in re.findall(r"\]\(([^)]+)\)", read(page)):
            if "://" not in url:
                target = Path((page.parent / url).absolute())
                assert target.resolve().is_relative_to(ROOT.resolve()), url
                assert target.resolve() in files, url
                links += 1

db = read("models/logical/ecommerce-logico.dbml")
mm = read("models/logical/ecommerce-logico.mmd")
dd = read("docs/03-dicionario-de-dados.md")
matrix = read("docs/04-matriz-de-relacionamentos.md")
prefix = "models/conceptual/ecommerce-conceitual."
cells = ET.fromstring(read(prefix + "drawio")).findall(".//mxCell")
assert len({c.get("id") for c in cells}) == len(cells)
edges = {(c.get("source"), c.get("target")) for c in cells if c.get("edge")}
entities = {n for pair in edges for n in pair}
assert entities <= {c.get("id") for c in cells if c.get("vertex")}
assert entities == set(re.findall(r"Table (\w+) \{", db))
assert entities == set(re.findall(r"    (\w+) \{", mm))
assert entities == set(re.findall(r"## (\w+)", dd))
seen = {"cliente"}
for _ in entities:
    for a, b in edges:
        if a in seen or b in seen:
            seen.update((a, b))
assert seen == entities and len(entities) == len(edges) == 16

columns = 0
for name in entities:
    block = db.split("Table " + name + " {")[1].split("\n}")[0]
    rows = re.findall(r"^  (\w+) (\S+) \[(.*)\]", block, re.M)
    m = mm.split("    " + name + " {")[1].split("    }")[0]
    d = dd.split("## " + name + "\n")[1].split("## ")[0]
    assert len(rows) == len(m.strip().splitlines()) == d.count("\n| ") - 1
    pk = [k for k, _, flags in rows if flags.startswith("pk,")]
    composite = re.search(r"\(([^)]+)\) \[pk\]", block)
    if composite:
        pk = composite.group(1).split(", ")
    assert pk, name
    for key, typ, flags in rows:
        columns += 1
        assert not re.search(r"cvv|cvc|numero_cartao|codigo_seguranca|^pan$", key)
        row = next(line for line in d.splitlines() if line.startswith("| " + key + " |"))
        fields = [s.strip() for s in row.split("|")]
        assert fields[3] == typ and (fields[4] == "Sim") == ("not null" in flags)
        assert fields[6] in flags and fields[7] in flags
        line = next(line for line in m.splitlines() if line.strip() and line.split()[1] == key)
        assert line.split()[0] == typ.split("(")[0]
        assert (key in pk) == ("PK" in fields[5])
        assert (f" {name}.{key} [delete:" in db) == ("FK" in fields[5])
        for tag in ("PK", "FK"):
            assert (tag in line) == (tag in fields[5]), (name, key)
        assert ("UK" in line) == ("unique" in flags)
assert columns == 72
assert "(id_vendedor, id_produto) [unique]" in db
assert db.count("Ref: ") == len(edges)
for a, b in edges:
    row = next(line for line in matrix.splitlines()
               if line.startswith("| R") and line.split("|")[2].strip() == a
               and line.split("|")[4].strip() == b)
    _, _, _, verb, _, count, inverse, *_ = [s.strip() for s in row.split("|")]
    assert inverse == "1..1"
    op = "-" if count == "0..1" else "<"
    assert f"Ref: {a}.id_{a} {op} {b}.id_{a} " in db
    end = {"0..1": "o|", "1..N": "|{", "0..N": "o{"}[count]
    assert any(f'    {a} ||{line}{end} {b} : "{verb}"' in mm for line in ("--", ".."))
for page in ("docs/01-escopo-e-requisitos.md", "docs/02-regras-de-negocio.md",
             "docs/07-rastreabilidade.md", "validation/cenarios-de-teste.md",
             "validation/relatorio-final.md"):
    assert set(re.findall(r"RN\d{3}", read(page))) == {f"RN{i:03}" for i in range(1, 18)}
assert set(re.findall(r"C\d{2}", read("docs/07-rastreabilidade.md"))) == {
    f"C{i:02}" for i in range(1, 27)}
assert len(re.findall(r"^\| C\d{2} ", read("validation/cenarios-de-teste.md"), re.M)) == 26

png = (ROOT / (prefix + "png")).read_bytes()
pdf = (ROOT / (prefix + "pdf")).read_bytes()
assert png.startswith(b"\x89PNG\r\n\x1a\n")
assert struct.unpack(">II", png[16:24]) == (3640, 2600)
i, data = 8, bytearray()
while i < len(png):
    size = int.from_bytes(png[i:i+4], "big")
    chunk = png[i+4:i+8+size]
    assert zlib.crc32(chunk) == int.from_bytes(png[i+8+size:i+12+size], "big")
    if chunk[:4] == b"IDAT":
        data.extend(chunk[4:])
    i += size + 12
assert len(zlib.decompress(data)) == 2600 * (3640 * 3 + 1)
assert pdf.startswith(b"%PDF-") and pdf.rstrip().endswith(b"%%EOF") and data in pdf
print(f"{len(files)} arquivos, {links} links internos, {len(entities)} entidades, "
      f"{len(edges)} vínculos, {columns} colunas. Verificação estática concluída.")
