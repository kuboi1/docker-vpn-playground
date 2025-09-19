FROM ubuntu:24.04

WORKDIR /vpn

# Install basic console tools
RUN apt-get update && \
	apt-get install -y \
		openvpn \
		curl \
		iputils-ping \
		openssh-client \
		net-tools \
		nano \
		less \
		netcat-traditional \
		python3 \
		python3-yaml \ 
	&& rm -rf /var/lib/apt/lists/*

COPY packages.yml /vpn/packages.yml

# Install packages specified in the packages.yml file
RUN EXTRA_PACKAGES=$(python3 -c "import yaml; packages = yaml.safe_load(open('/vpn/packages.yml')).get('packages') or []; print(' '.join(packages))") \
    && if [ ! -z "$EXTRA_PACKAGES" ]; then apt-get update && apt-get install -y $EXTRA_PACKAGES && rm -rf /var/lib/apt/lists/*; fi

RUN rm /vpn/packages.yml
