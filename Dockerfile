FROM python:3.8-slim

# Install specific Chrome version
RUN apt-get update && apt-get install -y \
    wget \
    unzip \
    chromium \
    chromium-driver \
    xvfb \
    && rm -rf /var/lib/apt/lists/*

# Set correct Chrome binary path
ENV CHROME_BIN=/usr/bin/chromium
ENV CHROMEDRIVER_PATH=/usr/bin/chromedriver

# Verify versions
RUN echo "Chrome version:" && chromium --version
RUN echo "Chromedriver version:" && chromedriver --version
