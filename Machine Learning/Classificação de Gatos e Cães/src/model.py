import keras
from keras import layers, models

IMG_SHAPE = (160, 160, 3)


def build_model(fine_tune_at=None):
    base = keras.applications.MobileNetV2(
        input_shape=IMG_SHAPE, include_top=False, weights="imagenet"
    )
    base.trainable = False  # feature extraction

    if fine_tune_at is not None:  # fine-tuning
        base.trainable = True
        for layer in base.layers[:fine_tune_at]:
            layer.trainable = False

    augmentation = keras.Sequential([
        layers.RandomFlip("horizontal"),
        layers.RandomRotation(0.1),
    ])

    inputs = layers.Input(shape=IMG_SHAPE)
    x = augmentation(inputs)
    x = base(x, training=False)
    x = layers.GlobalAveragePooling2D()(x)
    x = layers.Dropout(0.2)(x)
    outputs = layers.Dense(1, activation="sigmoid")(x)  # binário
    return models.Model(inputs, outputs), base