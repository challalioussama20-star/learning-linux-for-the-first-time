# learning-linux-for-the-first-time
Here i will drop what ever i will be able to learn from my time as bioinformatic student 
# How to Install Ubuntu Linux on VirtualBox

Here are the exact steps I followed to set up my Ubuntu virtual machine:

1. Download the required files: Search for and download the VirtualBox installer (choose the version matching your host operating system, such as Windows or macOS) and the Ubuntu ISO image from their official websites.
2. Check and install Microsoft Visual C++ Redistributable (if needed on Windows): If VirtualBox asks for it or shows a missing runtime/DLL error, check if it is already installed or download the right version for your PC:
   - How to check your PC architecture: On Windows, open Settings > System > About (Paramètres > Système > Informations système) and look at "System type" (Type du système).
   - Where to download: Search for "Microsoft Visual C++ Redistributable latest supported downloads" on the official Microsoft Learn site (learn.microsoft.com).
   - Which file to choose depending on your PC:
     - x64 (VC_redist.x64.exe): Download this if your PC says "64-bit operating system, x64-based processor" (most modern Intel and AMD Windows PCs).
     - x86 (VC_redist.x86.exe): Download this only if you have an older "32-bit operating system, x86-based processor".
     - ARM64 (VC_redist.arm64.exe): Download this if your PC says "ARM-based processor" (such as Surface Pro X or Snapdragon laptops).
       https://learn.microsoft.com/fr-fr/cpp/windows/latest-supported-vc-redist?view=msvc-170
3. Install ubuntu and VirtualBox: Run the VirtualBox installer (using the default installation settings is completely fine) and launch the application.
  https://www.virtualbox.org  https://ubuntu.com/download
5. Create a new Virtual Machine: Click New (Nouvelle), name your VM (e.g., Ubuntu VM), and ensure the Type is set to Linux and the Version to Ubuntu.
6. Configure hardware parameters: 
   - Memory (RAM) & CPU: Adjust the sliders up to the maximum limit of the green zone (staying at the border between green and orange ensures smooth VM performance without slowing down your main computer).
   - Virtual Hard Disk: Allocate 50 GB (50 Go) of storage space (this only reserves virtual space and will not erase your actual hard drive).
7. Load the Ubuntu ISO image: Select your newly created VM, go to Settings (Configuration) > Storage (Stockage), click on the empty disk icon under Controller: IDE (Contrôleur : IDE), and select your downloaded Ubuntu .iso file.
8. Start and install Ubuntu: Click Start (Démarrer) to boot the VM, select Try or Install Ubuntu, and follow the on-screen setup prompts (choose your language, keyboard layout, create your username and password, and wait 5–10 minutes for the installation to finish).
9. Reboot into your new system: Once the installation completes, click Restart Now (if prompted to remove the installation medium, simply press Enter—VirtualBox usually ejects the ISO file automatically).

### Video Reference
For a full visual walkthrough of these steps, check out the tutorial I followed :
- [Comment Installer Linux sur une Machine Virtuelle (Ubuntu sur VirtualBox)](https://youtu.be/trLrsuPVAV8?si=h1j7Taidq7-zu8Kg)
