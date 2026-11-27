# learning-linux-for-the-first-time
Here i will drop what ever i will be able to learn from my time as bioinformatic student 
# How to Install Ubuntu Linux on VirtualBox

Here are the exact steps I followed to set up my Ubuntu virtual machine:

1. Download the required files: Search for and download the VirtualBox installer (choose the version matching your host operating system, such as Windows or macOS) and the Ubuntu ISO image from their official websites.
2. Install and open VirtualBox: Run the VirtualBox installer (using the default installation settings is completely fine) and launch the application.
3. Create a new Virtual Machine: Click New (Nouvelle), name your VM (e.g., Ubuntu VM), and ensure the Type is set to Linux and the Version to Ubuntu.
4. Configure hardware parameters: 
   - Memory (RAM) & CPU: Adjust the sliders up to the maximum limit of the green zone (staying at the border between green and orange ensures smooth VM performance without slowing down your main computer).
   - Virtual Hard Disk: Allocate 50 GB (50 Go) of storage space (this only reserves virtual space and will not erase your actual hard drive).
5. Load the Ubuntu ISO image: Select your newly created VM, go to Settings (Configuration) > Storage (Stockage), click on the empty disk icon under Controller: IDE (Contrôleur : IDE), and select your downloaded Ubuntu .iso file.
6. Start and install Ubuntu: Click Start (Démarrer) to boot the VM, select Try or Install Ubuntu, and follow the on-screen setup prompts (choose your language, keyboard layout, create your username and password, and wait 5–10 minutes for the installation to finish).
7. Reboot into your new system: Once the installation completes, click Restart Now (if prompted to remove the installation medium, simply press Enter—VirtualBox usually ejects the ISO file automatically).

### Video Reference
For a full visual walkthrough of these steps, check out the tutorial I followed:
- [Comment Installer Linux sur une Machine Virtuelle (Ubuntu sur VirtualBox)](https://youtu.be/trLrsuPVAV8?si=h1j7Taidq7-zu8Kg)
