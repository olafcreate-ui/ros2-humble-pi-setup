#!/usr/bin/env bash
set -e

WORKSPACE=~/ros2_humble
TARBALL_URL="https://olafs-code-repo-artifacts.s3.us-east-1.amazonaws.com/ros2_humble_install_pi5.tar.gz"

echo "=== Creating workspace ==="
mkdir -p $WORKSPACE/src
cd $WORKSPACE

echo "=== Importing ROS2 source ==="
vcs import src < ../ros2.repos

echo "=== Applying patches ==="
for p in ../patches/*.patch; do
    echo "Applying $p..."
    git apply $p || true
done

echo "=== Downloading prebuilt install ==="
if [ ! -d "install" ]; then
    curl -L $TARBALL_URL -o ros2_install.tar.gz
    tar xzf ros2_install.tar.gz
    rm ros2_install.tar.gz
fi

echo "=== Sourcing environment ==="
source install/local_setup.bash

echo "=== Done! Test with: ros2 run demo_nodes_cpp talker ==="

