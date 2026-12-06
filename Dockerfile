FROM ubuntu:24.4

RUN apt-get update && apt-get install -y\
	build-essential ninja-build python3-pip libgl1-mesa-dev \
	libxkbcommon-dev libfontconfig1-dev libdbus1-dev

RUN pip install --break-system-packages cmake aqtinstall \
&& aqt install-qt linux desktop 6.11.0 linux_gcc_64 -0 /opt/Qt \
 -m qt5compat qtshadertools qtmultimedia

ENV CMAKE_PREFIX_PATH=/opt/Qt/6.11.0/gcc_64

WORKDIR /app
COPY . .
RUN cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Release \
&& cmake --build build
