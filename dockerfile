# Use an official lightweight base image
FROM ubuntu:22.04

# Avoid user interaction during install
# ENV DEBIAN_FRONTEND=noninteractive

# # Update and install OpenSSH server
# RUN apt-get update && \
#     apt-get install -y openssh-server && \
#     mkdir /var/run/sshd

# # Set root password (for demo/testing only – don't use in production)
# RUN echo 'root:yourpassword' | chpasswd

# # Allow root login via SSH (again, only for testing)
# RUN sed -i 's/#PermitRootLogin prohibit-password/PermitRootLogin yes/' /etc/ssh/sshd_config

# # Expose port 22
# EXPOSE 22

# # Start SSH daemon
# CMD ["/usr/sbin/sshd", "-D"]

# RUN apt update -y

# # run some installations
# # vm
# RUN apt install vim -y

# # install network tools and other related
# RUN apt install net-tools -y
# RUN apt install iputils-ping -y
# RUN apt install openssh-server -y
# RUN apt install systemd -y 

# # start the ssh service
# RUN service ssh start

   
# Start with a clean base image
# Use Ubuntu as base


# Disable interactive prompts
ENV DEBIAN_FRONTEND=noninteractive
ENV ROOT_PASSWORD=password

# Install OpenSSH and other useful tools
RUN apt update && \
    apt install -y openssh-server sudo curl vim  net-tools iputils-ping systemd ufw && \
    apt clean && \
    rm -rf /var/lib/apt/lists/*

# Set root password
RUN echo "root:${ROOT_PASSWORD}" | chpasswd

# Prepare SSH service
RUN mkdir -p /var/run/sshd

# Enable root login and password login
RUN sed -i 's/#\?PermitRootLogin.*/PermitRootLogin yes/' /etc/ssh/sshd_config && \
    sed -i 's/#\?PasswordAuthentication.*/PasswordAuthentication yes/' /etc/ssh/sshd_config

# Expose SSH port (doesn't run unless you start container, but metadata is saved)
EXPOSE 22

# Default command to start SSH (only used if you run it)
CMD ["/usr/sbin/sshd", "-D"]

# hekkwefkek idwijdjdj

