FROM python:2.7-slim

# Install system packages required by PRET
# (Debian buster is archived, so point APT to archive.debian.org)
RUN sed -i 's|deb.debian.org|archive.debian.org|g' /etc/apt/sources.list && \
    sed -i '/security.debian.org/d' /etc/apt/sources.list && \
    apt-get update && \
    apt-get install -y --no-install-recommends \
        build-essential \
        imagemagick \
        ghostscript && \
    rm -rf /var/lib/apt/lists/*

# Set work directory inside the container
WORKDIR /opt/pret

# Copy PRET repo into the image
COPY . .

# Python2 dependencies
RUN pip install --no-cache-dir \
        colorama \
        pysnmp \
        requests \
        win_unicode_console && \
    chmod +x pret.py

# Default entrypoint – override args at `docker run` time
ENTRYPOINT ["python", "pret.py"]

