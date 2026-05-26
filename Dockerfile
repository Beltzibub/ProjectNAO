FROM ubuntu:14.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y \
    python2.7 \
    python-tk \
    python-pip \
    libboost-all-dev \
    wget curl \
    xvfb x11vnc fluxbox \
    novnc websockify \
    && rm -rf /var/lib/apt/lists/*

ENV PYTHONPATH=/home/nao/project/pynaoqi-linux-lib
ENV LD_LIBRARY_PATH=/home/nao/project/pynaoqi-linux-lib
ENV DISPLAY=:1

WORKDIR /home/nao/project
COPY . /home/nao/project

EXPOSE 6080

CMD Xvfb :1 -screen 0 1280x800x24 & \
    sleep 1 && fluxbox & \
    sleep 1 && x11vnc -display :1 -nopw -listen localhost -xkb & \
    websockify --web /usr/share/novnc 6080 localhost:5900 & \
    sleep 2 && python nao_setup/nao_settings.py