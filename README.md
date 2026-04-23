Explanation of Dockerfile:

FROM python:3.9-slim - Uses a lightweight Python image.
WORKDIR /app - Sets /app as the working directory inside the container.
COPY . /app - Copies project files to the container.
RUN pip install -r requirements.txt - Installs dependencies.
EXPOSE 5000 - Opens port 5000 for external access.
CMD ["python", "app.py"] - Runs the Flask app.

Building and Running the Docker Container

Step 1: Build the Docker Image
Run this command in the terminal:

`docker build -t flask-docker-app`

-t flask-docker-app assigns a tag (name) to the image.
. refers to the current directory where the Dockerfile is located.
Step 2: Run the Docker Container
`docker run -p 5000:5000 flask-docker-app`

-p 5000:5000 maps the container’s port 5000 to the local machine.
Step 3: Test the Flask App
Open a browser and visit: http://localhost:5000
