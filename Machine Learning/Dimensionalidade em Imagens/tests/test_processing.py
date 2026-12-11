import os
import sys

# Garante que a pasta raiz do projeto esteja no caminho de importação
PROJECT_ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), ".."))
if PROJECT_ROOT not in sys.path:
    sys.path.insert(0, PROJECT_ROOT)

from src.image_processor import (
    rgb_to_grayscale,
    grayscale_to_binary,
    convert_image_to_grayscale,
    convert_image_to_binary,
)


def test_rgb_to_grayscale():
    # Preto e branco puros
    assert rgb_to_grayscale(0, 0, 0) == 0
    assert rgb_to_grayscale(255, 255, 255) == 255

    # Canais isolados (verificando os pesos 0.299, 0.587, 0.114)
    assert rgb_to_grayscale(255, 0, 0) == 76    # int(0.299 * 255) = 76
    assert rgb_to_grayscale(0, 255, 0) == 149   # int(0.587 * 255) = 149
    assert rgb_to_grayscale(0, 0, 255) == 29    # int(0.114 * 255) = 29

    # Cor mista: int(0.299*100 + 0.587*150 + 0.114*200) = int(140.75) = 140
    assert rgb_to_grayscale(100, 150, 200) == 140


def test_grayscale_to_binary():
    # Limiar padrão (128)
    assert grayscale_to_binary(0) == 0
    assert grayscale_to_binary(127) == 0
    assert grayscale_to_binary(128) == 255
    assert grayscale_to_binary(255) == 255

    # Limiar personalizado
    assert grayscale_to_binary(150, threshold=200) == 0
    assert grayscale_to_binary(200, threshold=200) == 255


def test_full_image_conversion():
    sample_rgb = [
        [(0, 0, 0), (255, 255, 255)],
        [(255, 0, 0), (0, 255, 0)],
    ]

    expected_gray = [
        [0, 255],
        [76, 149],
    ]
    gray_result = convert_image_to_grayscale(sample_rgb)
    assert gray_result == expected_gray, f"Esperado {expected_gray}, obtido {gray_result}"

    expected_binary = [
        [0, 255],
        [0, 255],
    ]
    binary_result = convert_image_to_binary(gray_result, threshold=128)
    assert binary_result == expected_binary, f"Esperado {expected_binary}, obtido {binary_result}"


if __name__ == "__main__":
    test_rgb_to_grayscale()
    test_grayscale_to_binary()
    test_full_image_conversion()
    print("Todos os testes passaram com sucesso!")