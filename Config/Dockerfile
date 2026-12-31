
FROM ghcr.io/anomalyco/opencode:2.7.0

# Environnement généraliste
RUN apk add --no-cache \
	bash \
	git \
	curl \
	jq \
	ripgrep \
	build-base \
	cmake \
	pkgconf \
	clang \
	llvm \
	gdb \
	valgrind \
	linux-headers \
	nodejs \
	npm \
	python3 \
	py3-pip \
	php84 \
	composer \
	openjdk21-jdk \
	postgresql17-client

# Développement ARM / STM32
RUN apk add --no-cache \
	gcc-arm-none-eabi \
	g++-arm-none-eabi \
	newlib \
	openocd \
	stlink

# Développement ESP32 et RISC-V
RUN apk add --no-cache \
	gcc-xtensa-esp32-elf \
	gcc-riscv-none-elf

# AVR, programmation et Linux embarqué
RUN apk add --no-cache \
	avrdude \
	dfu-util \
	dtc \
	qemu-system-arm

WORKDIR /workspace

