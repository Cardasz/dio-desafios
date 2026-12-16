import csv
from collections import Counter, defaultdict
from datetime import datetime
from pathlib import Path

BASE = Path(__file__).resolve().parents[1]
CAMPOS = ['inicio', 'servico', 'origem', 'falhas', 'contas_com_falha',
          'sucessos', 'padrao', 'sucesso_apos_falhas']


def resumir(eventos):
    grupos = defaultdict(list)
    for evento in eventos:
        instante = datetime.fromisoformat(evento['instante'])
        inicio = instante.replace(minute=instante.minute // 5 * 5, second=0, microsecond=0)
        if evento['resultado'] not in ('falha', 'sucesso'):
            raise ValueError('Resultado inválido')
        chave = inicio, evento['servico'], evento['origem']
        grupos[chave].append((instante, evento['conta'], evento['resultado']))

    for (inicio, servico, origem), registros in sorted(grupos.items()):
        falhas = Counter()
        sucessos = 0
        posterior = False
        for _, conta, resultado in sorted(registros, key=lambda item: item[0]):
            if resultado == 'falha':
                falhas[conta] += 1
            else:
                sucessos += 1
                if falhas[conta] >= 5:
                    posterior = True
        sinais = []
        if max(falhas.values(), default=0) >= 5:
            sinais.append('concentrado')
        if len(falhas) >= 5:
            sinais.append('distribuído')
        yield dict(zip(CAMPOS, [inicio.isoformat(), servico, origem, sum(falhas.values()),
                                len(falhas), sucessos, ' + '.join(sinais) or 'sem alerta',
                                'sim' if posterior else 'não']))


def main():
    destino = BASE / 'resultados' / 'resumo.csv'
    destino.parent.mkdir(exist_ok=True)
    with (BASE / 'dados' / 'eventos.csv').open(encoding='utf-8-sig', newline='') as entrada:
        linhas = list(resumir(csv.DictReader(entrada)))
    with destino.open('w', encoding='utf-8', newline='') as saida:
        writer = csv.DictWriter(saida, fieldnames=CAMPOS)
        writer.writeheader()
        writer.writerows(linhas)
    for linha in linhas:
        print(linha['servico'], linha['origem'], linha['padrao'],
              '| sucesso após falhas:', linha['sucesso_apos_falhas'])


if __name__ == '__main__':
    main()
