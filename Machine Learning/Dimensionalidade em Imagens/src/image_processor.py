def rgb_to_grayscale(r, g, b):

    return int(0.299 * r + 0.587 * g + 0.114 * b)


def grayscale_to_binary(pixel, threshold=128):

    return 255 if pixel >= threshold else 0


def convert_image_to_grayscale(rgb_pixels):

    gray_image = []
    for row in rgb_pixels:
        gray_row = []
        for r, g, b in row:
            gray_value = rgb_to_grayscale(r, g, b)
            gray_row.append(gray_value)
        gray_image.append(gray_row)
    return gray_image


def convert_image_to_binary(gray_pixels, threshold=128):

    binary_image = []
    for row in gray_pixels:
        binary_row = []
        for pixel in row:
            binary_value = grayscale_to_binary(pixel, threshold)
            binary_row.append(binary_value)
        binary_image.append(binary_row)
    return binary_image