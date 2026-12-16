import csv
import unittest
from src.analisar import BASE, resumir


def evento(segundo, conta='X', resultado='falha', origem='A', servico='FTP'):
    return dict(instante=f'2026-01-01T00:{segundo // 60:02}:{segundo % 60:02}',
                conta=conta, resultado=resultado, origem=origem, servico=servico)


class TestAnalise(unittest.TestCase):
    def test_amostra(self):
        with (BASE / 'dados/eventos.csv').open(encoding='utf-8') as arquivo:
            linhas = list(resumir(csv.DictReader(arquivo)))
        self.assertEqual([(r['falhas'], r['contas_com_falha'], r['padrao'],
                           r['sucesso_apos_falhas']) for r in linhas], [
            (5, 1, 'concentrado', 'não'), (5, 1, 'concentrado', 'sim'),
            (5, 5, 'distribuído', 'não'), (1, 1, 'sem alerta', 'não')])

    def test_ordem(self):
        falhas = [evento(i) for i in range(1, 6)]
        for segundo, esperado in [(0, 'não'), (6, 'sim')]:
            linha = next(resumir([evento(segundo, resultado='sucesso')] + falhas))
            self.assertEqual(linha['sucesso_apos_falhas'], esperado)

    def test_outra_conta(self):
        dados = [evento(i) for i in range(5)] + [evento(6, 'Y', 'sucesso')]
        self.assertEqual(next(resumir(dados))['sucesso_apos_falhas'], 'não')

    def test_separacao(self):
        dados = [evento(i) for i in range(4)]
        dados.extend([evento(300), evento(5, origem='B'), evento(6, servico='SMB')])
        linhas = list(resumir(dados))
        self.assertEqual(len(linhas), 4)
        self.assertTrue(all(r['padrao'] == 'sem alerta' for r in linhas))

    def test_sinais_simultaneos(self):
        dados = [evento(i) for i in range(5)] + [evento(i, str(i)) for i in range(5, 9)]
        self.assertEqual(next(resumir(dados))['padrao'], 'concentrado + distribuído')

    def test_resultado_invalido(self):
        with self.assertRaises(ValueError):
            list(resumir([evento(0, resultado='desconhecido')]))


if __name__ == '__main__':
    unittest.main()
