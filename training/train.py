# Import libraries.
from google.cloud import bigquery
import os
from dotenv import load_dotenv
from sklearn.model_selection import train_test_split
from sklearn.ensemble import RandomForestClassifier

# Import modules from this project.
from feature_engineering import build_features

# Call load environment.
load_dotenv()

# Get variables from environment.
PROJECT_ID = os.getenv("PROJECT_ID")
TABLE_ID = os.getenv("TABLE_ID")

# Connect bigquery from project_id.
client = bigquery.Client(project=PROJECT_ID)

# Get and query data.
query = f"SELECT * FROM `{TABLE_ID}`"
df = client.query(query).to_dataframe()

# Build features and target.
X, y = build_features(df)

# Division in (80%) and test (20%).
X_train, X_test, y_train, y_test = train_test_split(
    X, y, test_size=0.2, random_state=42, stratify=y
)

# Create and train model.
model = RandomForestClassifier(n_estimators=100, random_state=42)
model.fit(X_train, y_train)

print(f"Treino: {len(X_train)} linhas | Teste: {len(X_test)} linhas")