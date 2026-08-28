# Official image from docker/python. It has OS, configurations, Python, etc. Just as a VM,
# however turned off.
FROM python:3.13-slim

# Create if does not exist and defines a directory called /app inside the container (the one that will run in this "VM").
# From now on, all commands are going to be run inside this folder.
WORKDIR /app

# Copy the requirements file from this computer to the container ("VM") in the current folder (the "."), therefore 
# in the app.
# Usage: copy <origin> <destiny>, 
COPY requirements.txt .

# Just to install the requirements, we don't need cache.
RUN pip install --no-cache-dir -r requirements.txt

# Usage: copy <origin> <destiny>.
# Applying again, after install requirements to reuse the cache and don't need to reinstall all over again
# in case of changeing the main.py file only.
# Does not copy if there's in dockerignore.
COPY . .

# Command that runs after the container runs.
# It's recommended to split words, therefore it's the same as run:
# uvicorn src.main:app --host 0.0.0.0 --port 8080
CMD ["uvicorn", "src.main:app", "--host", "0.0.0.0", "--port", "8080"]