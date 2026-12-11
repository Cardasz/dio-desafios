def read_ppm(filepath):
    
    tokens = []

    with open(filepath, "r", encoding="utf-8") as file:
        for line in file:
            # Remove comentários iniciados por '#'
            line = line.split("#", 1)[0].strip()
            if line:
                tokens.extend(line.split())

    if not tokens:
        raise ValueError("O arquivo PPM está vazio.")

    magic_number = tokens[0]
    if magic_number != "P3":
        raise ValueError(f"Formato não suportado: '{magic_number}'. Use PPM ASCII (P3).")

    width = int(tokens[1])
    height = int(tokens[2])
    max_val = int(tokens[3])

    expected_values = width * height * 3
    pixel_values = [int(value) for value in tokens[4:]]

    if len(pixel_values) != expected_values:
        raise ValueError(
            f"Quantidade de valores inválida: esperado {expected_values}, "
            f"encontrado {len(pixel_values)}."
        )

    pixels = []
    index = 0
    for _ in range(height):
        row = []
        for _ in range(width):
            r = pixel_values[index]
            g = pixel_values[index + 1]
            b = pixel_values[index + 2]
            row.append((r, g, b))
            index += 3
        pixels.append(row)

    return width, height, max_val, pixels