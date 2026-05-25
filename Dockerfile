FROM lscr.io/linuxserver/webtop:ubuntu-xfce

USER root

# Fix apt sources and install dependencies
RUN find /etc/apt/sources.list.d/ -type f -name "*.list" -exec sed -i 's/^deb/#deb/g' {} \; \
 && apt-get clean \
 && apt-get update \
 && apt-get install -y --no-install-recommends curl bzip2 ca-certificates wget \
 && rm -rf /var/lib/apt/lists/*

# Install micromamba
RUN wget -qO /usr/local/bin/micromamba \
    "https://github.com/mamba-org/micromamba-releases/releases/latest/download/micromamba-linux-64" \
 && chmod +x /usr/local/bin/micromamba \
 && micromamba create -y \
    -p /opt/conda/envs/nao27 \
    -c conda-forge python=2.7 tk pip \
 && micromamba clean -a -y

ENV PATH=/opt/conda/envs/nao27/bin:/usr/local/bin:$PATH

# Copy project files
COPY . /home/nao/project

ENV PYTHONPATH=/home/nao/project/pynaoqi-linux-lib:/home/nao/project
EXPOSE 3000