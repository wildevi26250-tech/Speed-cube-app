FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y \
    python3 \
    python3-pip \
    tigervnc-standalone-server \
    novnc \
    websockify \
    openbox \
    x11-utils \
    libgl1-mesa-glx \
    libdbus-1-3 \
    libfontconfig1 \
    libx11-xcb1 \
    libxrender1 \
    libxkbcommon-x11-0 \
    libxcb-cursor0 \
    libxcb-icccm4 \
    libxcb-image0 \
    libxcb-keysyms1 \
    libxcb-randr0 \
    libxcb-render-util0 \
    libxcb-shape0 \
    libxcb-shm0 \
    libxcb-sync1 \
    libxcb-util1 \
    libxcb-xinerama0 \
    libxcb-xfixes0 \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY requirements.txt .
RUN pip3 install --no-cache-dir -r requirements.txt

COPY main.py .
COPY icon.ico .
COPY start.sh .
COPY index.html /usr/share/novnc/index.html

RUN sed -i 's/\r$//' start.sh && chmod +x start.sh

EXPOSE 8080

CMD ["bash", "./start.sh"]
