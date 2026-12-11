import tensorflow as tf
import keras

IMG_SIZE = (160, 160)
BATCH_SIZE = 32
DATA_DIR = "../data/raw/PetImages"


def _preprocess(image, label):
    image = keras.applications.mobilenet_v2.preprocess_input(image)
    return image, label


def load_data():
    train = keras.utils.image_dataset_from_directory(
        DATA_DIR, validation_split=0.2, subset="training", seed=42,
        image_size=IMG_SIZE, batch_size=BATCH_SIZE, label_mode="int",
    )
    val_full = keras.utils.image_dataset_from_directory(
        DATA_DIR, validation_split=0.2, subset="validation", seed=42,
        image_size=IMG_SIZE, batch_size=BATCH_SIZE, label_mode="int",
    )
    class_names = train.class_names  # ['Cat', 'Dog']

    # divide os 20% restantes em validação (10%) e teste (10%)
    n_batches = val_full.cardinality().numpy()
    val = val_full.take(n_batches // 2)
    test = val_full.skip(n_batches // 2)

    def prep(ds, shuffle=False):
        ds = ds.map(_preprocess, num_parallel_calls=tf.data.AUTOTUNE)
        if shuffle:
            ds = ds.shuffle(1000)
        return ds.prefetch(tf.data.AUTOTUNE)

    n_total = train.cardinality().numpy() + n_batches
    return prep(train, True), prep(val), prep(test), class_names, n_total * BATCH_SIZE