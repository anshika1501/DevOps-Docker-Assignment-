
# Use Ubuntu as the base image
FROM ubuntu:latest

# Update package lists and install common utilities
RUN apt-get update && apt-get install -y \
    curl \
    git \
    vim \
    net-tools \
    && rm -rf /var/lib/apt/lists/*

# Create directories using mkdir
RUN mkdir -p /app/data /app/logs /app/config

# Create files using touch
RUN touch /app/data/sample.txt /app/logs/app.log

# Write content to files using echo
RUN echo "Welcome to DevOps!" > /app/data/welcome.txt && \
    echo "This is a sample log file" > /app/logs/app.log && \
    echo "Configuration settings" > /app/config/settings.conf

# Copy operations (demonstrating file manipulation)
RUN cp /app/data/welcome.txt /app/data/backup.txt

# List directory contents and save to file
RUN ls -la /app > /app/file_list.txt

# Display system information
RUN uname -a > /app/system_info.txt

# Set working directory
WORKDIR /app

# Set default command to run bash shell
CMD ["bash"]
