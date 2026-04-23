# Use an official lightweight Python image
FROM python:3.9-slim

# Set the working directory
WORKDIR /app

# Install dependencies
RUN pip install -r requirements.txt

# Copy project files into the container
COPY . /app

# Expose port 5000 for Flask
EXPOSE 5000

# Add a healthcheck to verify the app is responding
HEALTHCHECK --interval=30s --timeout=10s --start-period=5s --retries=3 \
  CMD curl --fail http://localhost:5000/ || exit 1

# Command to run the app
CMD ["python", "app.py"]
