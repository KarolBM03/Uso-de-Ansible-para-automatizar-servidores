# Imagen base
FROM ubuntu:22.04

# Evitar prompts interactivos
ENV DEBIAN_FRONTEND=noninteractive

# Actualizar e instalar SSH
RUN apt-get update && \
    apt-get install -y openssh-server sudo && \
    mkdir /var/run/sshd

# Crear usuario 'ansible' con contraseña 'ansible'
RUN useradd -m -s /bin/bash ansible && echo "ansible:ansible" | chpasswd

# Dar privilegios sudo sin password
RUN echo "ansible ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers

# Habilitar SSH root login y configurar puerto
RUN sed -i 's/#PermitRootLogin prohibit-password/PermitRootLogin yes/' /etc/ssh/sshd_config

# Exponer puerto SSH
EXPOSE 22

# Comando por defecto al iniciar el contenedor
CMD ["/usr/sbin/sshd", "-D"]
