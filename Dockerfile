# 1. Start from an official Python base image.
# The 'slim' version is smaller, which is good practice.
FROM python:3.11-slim

# 2. Set the working directory inside the container.
# This is where our app's files will live.
WORKDIR /app

# 3. Copy the requirements file into the container.
COPY requirements.txt .

# 4. Install the Python dependencies (Flask).
RUN pip install --no-cache-dir -r requirements.txt

# 5. Copy the rest of our application code (app.py) into the container.
COPY . .

# 6. Expose port 5000. This tells Docker that the app inside the container
# will be listening on this port.
EXPOSE 5000

# 7. The command to run when the container starts.
CMD ["python", "app.py"]