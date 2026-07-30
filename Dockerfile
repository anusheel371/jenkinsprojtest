# Lightweight official Python image
FROM python:3.12-slim

# Prevent Python from buffering stdout/stderr
ENV PYTHONUNBUFFERED=1

# Working directory
WORKDIR /app

# Copy dependency file first for better Docker layer caching
COPY requirements.txt .

# Install dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Copy application
COPY . .

# Expose application port
EXPOSE 8080

# Run the application
CMD ["python", "app.py"]
