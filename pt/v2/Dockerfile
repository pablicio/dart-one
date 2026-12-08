FROM ubuntu:24.04

RUN apt-get update \
 && DEBIAN_FRONTEND=noninteractive apt-get install -y \
    --no-install-recommends \
    curl git unzip xz-utils zip ca-certificates \
    openjdk-21-jdk-headless \
    clang cmake ninja-build pkg-config \
    libgtk-3-dev liblzma-dev libstdc++-12-dev \
    xvfb xdotool imagemagick fonts-noto-core \
    gsettings-desktop-schemas \
 && rm -rf /var/lib/apt/lists/*

ARG FLUTTER=3.50.1
ARG FSITE=https://storage.googleapis.com
ARG FPATH=flutter_infra_release/releases/stable/linux
RUN curl -fsSL -o /tmp/f.tar.xz \
    $FSITE/$FPATH/flutter_linux_$FLUTTER-stable.tar.xz \
 && tar -xJf /tmp/f.tar.xz -C /opt && rm /tmp/f.tar.xz \
 && git config --global --add safe.directory /opt/flutter
ENV PATH=/opt/flutter/bin:$PATH

ENV ANDROID_HOME=/opt/android-sdk
ENV PATH=$ANDROID_HOME/cmdline-tools/latest/bin:$PATH
ARG TOOLS=commandlinetools-linux-16111833_latest.zip
RUN mkdir -p $ANDROID_HOME/cmdline-tools \
 && curl -fsSL -o /tmp/t.zip \
    https://dl.google.com/android/repository/$TOOLS \
 && unzip -q /tmp/t.zip -d $ANDROID_HOME/cmdline-tools \
 && mv $ANDROID_HOME/cmdline-tools/cmdline-tools \
    $ANDROID_HOME/cmdline-tools/latest \
 && rm /tmp/t.zip \
 && yes | sdkmanager --licenses > /dev/null \
 && sdkmanager "platforms;android-36" \
    "build-tools;36.0.0" "platform-tools" > /dev/null

ARG NDK=android-ndk-r28c
ARG NDKV=28.2.13676358
RUN curl -fsSL -o /tmp/n.zip \
    https://dl.google.com/android/repository/$NDK-linux.zip \
 && unzip -q /tmp/n.zip -d /tmp && rm /tmp/n.zip \
 && mkdir -p $ANDROID_HOME/ndk \
 && mv /tmp/$NDK $ANDROID_HOME/ndk/$NDKV \
 && sdkmanager "cmake;3.22.1" > /dev/null

RUN flutter config --no-analytics \
 && flutter config --android-sdk $ANDROID_HOME \
 && flutter precache --linux --android \
 && yes | flutter doctor --android-licenses > /dev/null

ENV GRADLE_OPTS=-Dorg.gradle.jvmargs=-Xmx3g
WORKDIR /projeto
