# Import libraries.
import pandas as pd

# Feature and target columns.
TARGET = "species"
FEATURES = ["bill_length_mm", "bill_depth_mm", "flipper_length_mm", "body_mass_g"]


def build_features(df: pd.DataFrame) -> tuple[pd.DataFrame, pd.Series]:
    # Select feature columns.
    df = df[[TARGET] + FEATURES]

    # Drop NA.
    df = df.dropna()

    # Separate features from target.
    X = df.drop(columns=[TARGET])
    y = df[TARGET]

    return X, y
