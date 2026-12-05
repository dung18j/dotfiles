#!/usr/bin/env bash
set -euo pipefail

sudo dnf install https://mirrors.rpmfusion.org/free/fedora/rpmfusion-free-release-$(rpm -E %fedora).noarch.rpm https://mirrors.rpmfusion.org/nonfree/fedora/rpmfusion-nonfree-release-$(rpm -E %fedora).noarch.rpm

sudo dnf swap intel-media-driver intel-media-driver --repo=rpmfusion-nonfree --allowerasing

sudo dnf swap ffmpeg-free ffmpeg --allowerasing

vainfo | grep -i VAProfile
