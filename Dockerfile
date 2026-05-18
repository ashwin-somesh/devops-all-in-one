# Use an official, lightweight Python base image
FROM python:3.9-slim

# Set the working directory inside the container
WORKDIR /app

# Install dependencies directly (keeping it simple without requirements.txt)
RUN pip install --no-cache-dir flask

# Copy our app.py into the container's working directory
COPY app.py .

# Inform Docker that the container listens on port 5000
EXPOSE 5000

# Command to execute the application
CMD ["python", "app.py"]