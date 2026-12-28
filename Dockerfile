# Containerize the go application that we have created
# This is the Dockerfile that we will use to build the image
# and run the container

# Start with a base image
FROM python:3.7 

# Set the working directory inside the container
WORKDIR /app

# Copy  files to the working directory
COPY requirements.txt ./

# Download all the dependencies
RUN pip install -r requirements.txt

# Copy the source code to the working directory
COPY . .

# Expose the port on which the application will run
EXPOSE 8080

# Run the application
CMD ["python", "manage.py", "runserver", "0.0.0.0:8000"]