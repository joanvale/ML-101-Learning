# Use an official Python runtime as a parent image
FROM python:3.10-slim

# Set the working directory in the container
WORKDIR /ml101

# Copy the requirements file into the container at /app
COPY requirements.txt /ml101/

# Install any dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Copy the application files into the container
COPY . /ml101/

# Expose the port that the app runs on
EXPOSE 8000

# Run the command to start the FastAPI server
CMD ["uvicorn", "api:app", "--host", "0.0.0.0", "--port", "8000"]