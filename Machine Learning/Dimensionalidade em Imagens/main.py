import os
from src.image_reader import read_ppm
from src.image_processor import (
    convert_image_to_grayscale,
    convert_image_to_binary,
)
from src.image_writer import write_pgm, write_png


def process_image(input_path, output_dir, threshold=128):
    filename = os.path.splitext(os.path.basename(input_path))[0]
    png_dir = os.path.join(output_dir, "png")

    # Caminhos dos arquivos PGM
    gray_pgm_path = os.path.join(output_dir, f"{filename}_grayscale.pgm")
    binary_pgm_path = os.path.join(output_dir, f"{filename}_binary.pgm")

    # Caminhos dos arquivos PNG
    original_png_path = os.path.join(png_dir, f"{filename}_original.png")
    gray_png_path = os.path.join(png_dir, f"{filename}_grayscale.png")
    binary_png_path = os.path.join(png_dir, f"{filename}_binary.png")

    print(f"\nLendo imagem: {input_path}")
    width, height, max_val, rgb_pixels = read_ppm(input_path)
    print(f"Dimensões: {width}x{height} pixels (max_val={max_val})")

    # Salva a original em PNG
    write_png(original_png_path, width, height, rgb_pixels, is_rgb=True)

    # Conversão para escala de cinza (0 a 255)
    gray_pixels = convert_image_to_grayscale(rgb_pixels)
    write_pgm(gray_pgm_path, width, height, gray_pixels, max_val=255)
    write_png(gray_png_path, width, height, gray_pixels, is_rgb=False)
    print(f"Grayscale salvo em: {gray_pgm_path} e {gray_png_path}")

    # Conversão para binarizada (0 e 255)
    binary_pixels = convert_image_to_binary(gray_pixels, threshold=threshold)
    write_pgm(binary_pgm_path, width, height, binary_pixels, max_val=255)
    write_png(binary_png_path, width, height, binary_pixels, is_rgb=False)
    print(f"Binarizada (threshold={threshold}) salva em: {binary_pgm_path} e {binary_png_path}")


def main():
    base_dir = os.path.dirname(os.path.abspath(__file__))
    input_dir = os.path.join(base_dir, "images", "input")
    output_dir = os.path.join(base_dir, "images", "output")

    ppm_files = [f for f in os.listdir(input_dir) if f.lower().endswith(".ppm")]

    if not ppm_files:
        print("Nenhum arquivo .ppm encontrado em images/input/.")
        return

    for file_name in ppm_files:
        input_path = os.path.join(input_dir, file_name)
        process_image(input_path, output_dir, threshold=128)


if __name__ == "__main__":
    main()