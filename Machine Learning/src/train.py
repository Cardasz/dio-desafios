import tensorflow as tf


def compile_and_train(model, train, val, lr=1e-3, epochs=5):
    model.compile(
        optimizer=tf.keras.optimizers.Adam(learning_rate=lr),
        loss="binary_crossentropy",
        metrics=["accuracy"],
    )
    return model.fit(train, validation_data=val, epochs=epochs)