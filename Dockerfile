# Use an official Python runtime as a parent image
FROM python:3.9-slim

# Set the working directory in the container
WORKDIR /app

# Copy the dependencies file to the working directory
COPY requirements.txt .

# Install any needed packages specified in requirements.txt
# --no-cache-dir reduces image size
RUN pip install --no-cache-dir -r requirements.txt

# Copy the rest of the application code to the working directory
COPY . .

# Make port 5000 available to the world outside this container
EXPOSE 5000

# Define environment variable (optional, if you want to configure Flask host/port)
# ENV FLASK_APP app.py
# ENV FLASK_RUN_HOST 0.0.0.0

# Run app.py when the container launches
# Use "gunicorn" for a more production-ready setup if desired,
# but for simplicity, Flask's dev server is fine here.
CMD ["python", "app.py"]