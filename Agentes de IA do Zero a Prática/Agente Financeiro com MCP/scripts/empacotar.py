"""Cria e confere o ZIP de entrega sem incluir a árvore de trabalho inteira."""
from pathlib import Path
from zipfile import ZipFile, ZIP_DEFLATED
import os
import re
import subprocess

os.chdir(Path(__file__).resolve().parents[1])
nomes = """README.md .gitignore package.json package-lock.json config/.env.example
executar/Iniciar.cmd executar/Offline.cmd executar/Instalar-IA.cmd
entrega/Astra-Finance.html entrega/Responsivo.html
docs/AVALIACAO.md docs/OpenSpec.md
src/frontend/app.js src/frontend/index.html src/frontend/style.css
src/backend/servidor.mjs src/backend/mcp.mjs
src/agente/agente.mjs src/agente/ia.mjs src/agente/intencoes.mjs src/agente/consultas.mjs
src/integracoes/plaid.mjs src/integracoes/pluggy.mjs
dados/dados.json
scripts/demo.mjs scripts/empacotar.py scripts/modelo.mjs scripts/preparar.mjs
testes/testes.mjs testes/testes-sandbox.mjs testes/testes-ia.mjs""".split()
subprocess.run(['node', 'scripts/demo.mjs'], check=True)
privados = []
for arquivo in (Path('config/.env'), Path('config/.env.plaid')):
    if arquivo.exists():
        for linha in arquivo.read_text(encoding='utf-8-sig').splitlines():
            campo, _, valor = linha.partition('=')
            if campo.strip() in ('PLAID_SECRET','PLAID_CLIENT_ID','PLAID_ACCESS_TOKEN'):
                valor = valor.strip().strip('"').strip("'")
                if valor:
                    privados.append(valor.encode())
conteudos = {}
for nome in nomes:
    path = Path(nome)
    if path.is_symlink() or path.resolve() != Path.cwd() / nome or not path.resolve().is_relative_to(Path.cwd()):
        raise ValueError('Caminho inválido')
    dados = path.read_bytes()
    if any(s in dados for s in privados) or re.search(rb'access-sandbox-[\w-]{12,}', dados):
        raise ValueError('Revisar arquivo antes de distribuir: '+nome)
    conteudos[nome] = dados
if conteudos['config/.env.example'].decode().splitlines()!=['PLAID_CLIENT_ID=','PLAID_SECRET=','PLAID_ENV=sandbox']:
    raise ValueError('Modelo de configuração inesperado')
saida = Path('entrega/Entrega-Astra-Finance.zip')
with ZipFile(saida, 'w', ZIP_DEFLATED) as zipado:
    for nome,dados in conteudos.items():
        zipado.writestr(nome, dados)
with ZipFile(saida) as pacote:
    if pacote.testzip() or pacote.namelist()!=nomes or any(pacote.read(n)!=d for n,d in conteudos.items()):
        raise ValueError('Erro na verificação do ZIP')
print('ZIP verificado:',len(nomes),'arquivos,',saida.stat().st_size,'bytes')
