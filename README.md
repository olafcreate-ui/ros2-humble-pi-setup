# ROS2 Humble Pi Setup (Ubuntu 24.04 / Raspberry Pi 5)

This repo provides a **repeatable way to install ROS2 Humble Hawksbill** on Raspberry Pi 5 running Ubuntu 24.04 without rebuilding from source each time.
It includes:

- Scripts to automate workspace setup
- Patches needed for Ubuntu 24.04 compatibility
- Instructions for using a prebuilt `install` tarball

---

## Supported Versions
- **Ubuntu:** 24.04 LTS (Noble)
- **Raspberry Pi:** Raspberry Pi 5 (64-bit ARM)
- **ROS 2:** Humble Hawksbill (source build w/ patches applied)

---

## Usage Instructions

### 0. Install Ubuntu 24.04 on Raspberry Pi 5
Ensure a clean 64-bit Ubunutu 24.04 image is installed

### 1. Clone the Repo
```bash
git clone https://github.com/olafcreate-ui/ros2-humble-pi-setup ros2-humble-pi-setup
cd ros2-humble-pi-setup
```

### 2. Run the Setup Script
```bash
./setup.sh
```
The script will:
1. Create a ROS2 workspace
2. Import the source using `ros2.repos`
3. Apply patches automatically
4. Download and extract prebuilt `install` tarball
5. Source the ROS2 environment

### 3. Test ROS 2
```bash
ros2 run demo_nodes_cpp talker
# In another terminal
ros2 run demo_nodes_py listener
```

## Updating Patches or Rebuilding
1. Add new patches to `/patches` and submit a pull request
2. If you rebuild on a Pi, generate a new tarball:
  ```bash
cd ~/ros2_humble
tar czf ros2_humble_install_pi5_v2.tar.gz install
  ```
3. Update `TARBALL_URL` in `setup.sh` to point to the new tarball.

### Notes
* The tarball contains prebuilt binaries for **Raspberry Pi 5**, **Ubuntu 24.04**, **ARM64**.
* **Do not commit the tarball to Git** if it’s large; use cloud storage.
* This setup avoids long builds and ensures consistent environments across multiple devices.

## References
* [ROS 2 Humble Installation Guide](https://docs.ros.org/en/humble/Installation.html)
* [Original blog for Pi 5](https://lkseng.github.io/posts/2024/01/07/ros-2-humble-on-raspberrypi-5.html)


