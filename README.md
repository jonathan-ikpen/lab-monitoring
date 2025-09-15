# Laboratory-Realtime-System-Monitoring-Solution

***

# Introduction

This project introduces an innovative IT lab monitoring system designed to address a common challenge: ensuring students’ productive engagement in the computer lab environment. Typically, computers in IT labs are oriented away from the lecturer’s or lab assistant's view, which can lead to distractions like gaming or other non-educational activities. The system empowers lecturers to effectively monitor and manage students’ activities, fostering a conducive learning environment. Beyond educational settings, this monitoring solution can find applications in various sectors where effective surveillance and supervision are essential.

# Problem

In many computer labs, there’s no way for lecturers to see what students are doing on the computers. It’s impossible to supervise all the students individually, which leads to students sometimes using the computers for things unrelated to their studies.

# Aim

To create an effective monitoring system that empowers lecturers to supervise and guide students’ activities in computer labs, promoting a productive and focused learning environment.

# Proposed Solution

The IT lab monitoring system offers a comprehensive set of features to address the challenges identified in the problem statement. The proposed solution aims to create a conducive and monitored learning environment for students and lecturers alike. Key features of the system include:

## 1. Live Student Screen Preview:
One of the core elements of the system is the ability to provide lecturers with a real-time live preview of students' computer screens. This
feature allows lecturers to instantly monitor and assess the tasks and activities of each student, ensuring they stay on track with their assignments.
## 2. Live File System Monitoring:
In addition to screen previews, the system also tracks changes made by students within the file system. Any modifications to files, folders, or the
addition/removal of content are shared in real-time with the lecturer. This feature enhances the level of supervision and allows lecturers to quickly identify and address any deviations from the educational tasks.
## 3. Direct Messaging Capability:
the system also includes a feature that enables lecturers to communicate directly with students from the lecturer's computer. This real-time
messaging capability enhances communication within the learning environment, allowing lecturers to provide immediate guidance and assistance.
With these functionalities, the system provides an effective and specialized solution for IT labs, offering lecturers the tools they need to ensure a focused and productive learning environment for their students.

# How the client (student) and the server (lecturer) communicate.
  
## Output

![Realtime system monitoring solution](https://github.com/rigvedmaanas/Realtime-System-Monitoring-Solution/assets/77579661/388a71db-1b7e-4d96-b037-31508b7cd8f9)

### Server (lecturer) side
On the lecturer's side, the system allows the lecturer to view the screens of all connected students in real-time. It also includes a direct messaging capability, enabling lecturers to communicate directly with students from their computer, thus facilitating immediate guidance and support. Additionally, the lecturer has the capability to select individual student computers and access log files that provide a comprehensive record of all file system changes made by each respective student.
### Client (student) side
On the student's side, when the system is activated, the application operates silently in the background, without any noticeable changes in the system interface or performance. This discreet operation ensures that students can continue their work without disruptions.

# Scope of the project

## 1. Educational Settings:
Monitoring students' activity by lecturers within computer labs or classrooms, promoting a focused learning environment.
## 2. Business Environments:
Allowing managers in companies or firms to effectively supervise and monitor their staff's activities using their own systems, enhancing productivity and ensuring adherence to work-related tasks.

## 3. Parental Control:
Empowering parents to monitor their children's computer activities at home, ensuring safe and responsible internet usage.

# Changes that could be made in the future

## 1. System Locking Functionality:
A valuable addition would be the ability for lecturers to remotely lock student systems directly from the application, providing immediate control over student activities when necessary.
## 2. AI-Powered Activity Monitoring:
The implementation of artificial intelligence (AI) for real-time activity analysis, enabling the system to detect non-educational activities such as gaming, and automatically alerting the lecturer for timely intervention and guidance.

# Conclusion
In its current form, the system showcased here operates on a local host, with both the client (student) and the server (lecturer) running on the same system. However, it's important to note that the system's architecture is flexible and scalable. It has the potential to be expanded for implementation in scenarios where the server and client are separate systems or connected to different networks.

# How to run this program

## Dependencies

 - opencv-python~=4.8.0.76
 - numpy~=1.25.2
 - Pillow~=10.0.0
 - darkdetect~=0.8.0
 - customtkinter~=5.2.0
 - zfec~=1.5.7.2
 - setuptools~=65.5.1
 - mss~=9.0.1
 - watchdog~=3.0.0

## To install the required dependencies

```
pip3 install -r requirements.txt
```

## Detailed run & setup instructions (step-by-step)

Follow these steps to prepare a development environment and run the server (`main.py`) and client (`client.py`). This section includes extra troubleshooting tips for the binary wheel / NumPy / OpenCV issues encountered on some Windows setups.

1) Create and activate a virtual environment (recommended)

```powershell
# From project root (Windows PowerShell)
python -m venv .venv
.\.venv\Scripts\Activate.ps1
```

2) Upgrade packaging tools

```powershell
python -m pip install --upgrade pip setuptools wheel
```

3) Install NumPy and OpenCV carefully (Windows caveat)

- Some platforms may default to NumPy 2.x which breaks compatibility with prebuilt C extension wheels compiled against NumPy 1.x (you may see errors like "_ARRAY_API not found" or "module compiled using NumPy 1.x cannot be run in NumPy 2.x"). If that happens, follow this safe approach:

```powershell
# clear pip cache (optional but helpful)
pip cache purge

# uninstall any existing numpy/opencv in the venv
python -m pip uninstall -y numpy opencv-python opencv-python-headless

# Install a NumPy binary wheel compatible with opencv-python
python -m pip install numpy==1.26.4 --only-binary=:all:

# Install OpenCV wheel
python -m pip install opencv-python==4.8.0.76 --only-binary=:all:
```

If `--only-binary=:all:` fails because wheels for your Python version are not available, omit `--only-binary` and allow pip to choose.

4) Install remaining requirements

```powershell
pip install -r requirements.txt
```

5) Configure the client `SERVER_IP` and optional `directory_to_watch`

- Edit `client.py` and set `SERVER_IP` to the lecturer machine IP on your LAN (example `192.168.2.1`). By default `client.py` uses `SERVER_IP = "127.0.0.1"` for local testing.
- `client.py` will monitor the user's home directory by default. To monitor the entire filesystem, change `directory_to_watch` to `/` (Unix) or `C:\` (Windows) but be aware of permissions and large event volumes.

6) Network setup (for two physical PCs connected by an Ethernet cable)

- Connect the two PCs using a standard Ethernet cable. Modern NICs support Auto-MDI-X so a straight cable is fine.
- Assign static IPs on the same subnet to the Ethernet adapters (temporary):

```powershell
# On lecturer PC (run as admin)
New-NetIPAddress -InterfaceAlias "Ethernet" -IPAddress 192.168.2.1 -PrefixLength 24

# On student PC (run as admin)
New-NetIPAddress -InterfaceAlias "Ethernet" -IPAddress 192.168.2.2 -PrefixLength 24
```

7) Open firewall ports (UDP)

- On the lecturer (server) machine ensure UDP inbound rules exist for port `7387` (image packets) and `4000` (messages/logs). On both machines allow UDP inbound port `4000` so the server can reply to the client. Example PowerShell commands (as admin):

```powershell
New-NetFirewallRule -DisplayName "ITLMS UDP 7387" -Direction Inbound -Action Allow -Protocol UDP -LocalPort 7387
New-NetFirewallRule -DisplayName "ITLMS UDP 4000" -Direction Inbound -Action Allow -Protocol UDP -LocalPort 4000
```

8) Start the server and client

- On the lecturer PC (server):
```powershell
.\.venv\Scripts\Activate.ps1
python main.py
```

- On the student PC (client):
```powershell
.\.venv\Scripts\Activate.ps1
python client.py
```

9) Verify

- The server console (`main.py`) should print new connections and the client name.
- If you don't see connections:
	- Ensure `SERVER_IP` in `client.py` points to the server IP.
	- Check `Test-NetConnection -ComputerName <client-ip> -Port 4000 -Udp` or use Wireshark to inspect incoming UDP packets on server port 7387.

10) Security notes

- This project transmits screenshots and file activity over UDP unencrypted. Run tests only on an isolated and trusted LAN. Do not expose these ports on public networks.

Troubleshooting tips
- If you see NumPy/OpenCV errors during import ("_ARRAY_API not found" or similar) it's an ABI mismatch — follow step 3 to reinstall binary wheels.
- If file-system events are missing, ensure `directory_to_watch` points to a path the process has permission to access.
- If the server shows the client but frames don't appear, check that the client receives the "Share" command (server sends it to the client's messageIP) — the client console prints "Sharing" when it begins sending frames.


## Change the IP in `main.py` `client.py`
## Run `main.py` in the lecturer's computer
## Run `client.py` in the student's computer
