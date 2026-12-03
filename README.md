# ReBirth ReBirthed 2026

![ReBirth RB-338 interface](RR2026.png)

ReBirth RB-338 helped put a virtual studio on the desktop, bringing the sound and hands-on spirit of classic drum machines and bass synths to a whole generation of music makers. This little project is a tribute to that piece of music-making history: an Inno Setup script for bringing together ReBirth 2.0.1 and a community no-CD patch in one Windows installer that you can build yourself.

Huge thanks to **Propellerhead Software** for creating ReBirth, and to **[TheKikGen](https://github.com/TheKikGen/REBIRTH-NOCD)** for the no-CD patch and the work that helps keep ReBirth usable on modern Windows. The patch also addresses the old Windows Help screen that can cause a crash on first launch. Please visit the original repository for its instructions, updates and full credit.

Thanks also to whoever prepared and shared the ReBirth download linked by the patch project. Your work makes it much easier for people to revisit this classic. We haven't been able to verify the package creator's name, so if you know who should be credited, please let us know.

## How to build your windows 64 installer
**So you will be downloading 4 things**
- The Script: i made that will compile all the files into a single .exe so you can run and install Rebirth.  (Its called Rebirth_Setup.iss)
- The Zip: containing the cutdown rebirth original install files
- The entire patch repository: No-CD patch from Git, this is the magic that lets you run rebirth after installed (props to the guys who put this together)
- Ino Setup : this is a free well used install builder which uses the script you downloaded in step 1 to compile everything into a single .exe which will be your own personal install file for rebirth.

To start this off go make yourself a empty folder for you put your project files into. Call it whatever, then creat a folder called "Everything" inside.
<img width="690" height="330" alt="image" src="https://github.com/user-attachments/assets/06237b50-34fa-4d5e-83a6-5abce210e8e9" />

## Downloads (4 Items)

 **1 The Installer script** The Download `Rebirth_Setup.iss` from this repository.
<img width="974" height="715" alt="image" src="https://github.com/user-attachments/assets/af415b99-d220-4498-8cdc-5a7c482989bb" />

- **2 ReBirth files:** [Google Drive download folder](https://drive.google.com/drive/folders/1muEbBjOEPWV8sfCPhCAeE2MOysGMLiUH?usp=sharing), linked directly from TheKikGen's README. Look there for the ReBirth package; the build expects the 64-bit installer and the two disc data files listed below.

- **3 No-CD patch:** [TheKikGen/REBIRTH-NOCD](https://github.com/TheKikGen/REBIRTH-NOCD). Download the repository files, including the launcher executables.
- **4 Build tool:** [Inno Setup](https://jrsoftware.org/isinfo.php).

### Downloading the no-CD patch from GitHub

1. Open the [no-CD patch repository](https://github.com/TheKikGen/REBIRTH-NOCD).
2. Click the green **Code** button near the top of the file list.
3. In the menu that opens, click **Download ZIP**.
4. Save the ZIP file; you will be extracting it into project folder in the steps below.

![GitHub patch repository showing the Code menu and Download ZIP option](PatchGit.jpg)

The Drive link is a folder, not a verified direct link to a particular ZIP. ReBirth, its disc data, the patch binaries and the finished installer are not included in this repository.

## Build the installer

1. Add Rebirth_Setup.iss into your project folder next to your folder `Everything`
2. Extract the rebirth zip into your 'Everything' folder
3. Extract the contents of the downloaded no-CD patch repository in `Everything\REBIRTH-NOCD-main\`, including `rblaunch.bat` and the patch launcher files.

you should now have a project folder structure like this

```text
Your project folder/
├── Rebirth_Setup.iss
└── Everything/
    ├── ReBirth RB-338 2.0.1 Installer (64-bit).exe
    ├── RB20FUL.DAT
    ├── RB20UPD.DAT
    ├── rebirth.ico
    ├── other extracted ReBirth files and folders
    └── REBIRTH-NOCD-main/
        ├── rblaunch.bat
        ├── PatchLauncher32.exe
        └── other patch files
```

4. Install Inno Setup 
5. Open `Rebirth_Setup.iss` in Inno Setup and compile it. 
6. The fully compiled `ReBirth_RB-338_Complete_Setup.exe` is written alongside the script.

you should now have this

```text
Your project folder/
├── Rebirth_Setup.iss
├── ReBirth_RB-338_Complete_Setup.exe <<------This is your final installer for Rebirth
└── Everything/
    ├── ReBirth RB-338 2.0.1 Installer (64-bit).exe
    ├── RB20FUL.DAT
    ├── RB20UPD.DAT
    ├── rebirth.ico
    ├── other extracted ReBirth files and folders
    └── REBIRTH-NOCD-main/
        ├── rblaunch.bat
        ├── PatchLauncher32.exe
        └── other patch files
```

7. Run the resulting installer as an administrator and follow the bundled ReBirth setup. Launch ReBirth using the Start menu shortcut.

By default, ReBirth is installed in `C:\ReBirth RB-338`. The ReBirth installer may not make that location clear.

The Start menu shortcut should launch ReBirth correctly. If it doesn't, open `C:\ReBirth RB-338` and run `rblaunch.bat` directly. This starts ReBirth using the no-CD patch.

![Contents of the installed ReBirth folder](FinaDir.png)

The patch author recommends disabling Windows compatibility mode for the ReBirth files. See the [original patch instructions](https://github.com/TheKikGen/REBIRTH-NOCD) for details.

**Display tip:** If ReBirth's interface looks too small, try increasing Windows display scaling to 150–200%, depending on your monitor size and resolution. You can adjust this under **Settings → System → Display → Scale**.

The script copies the DAT and patch files before launching the bundled installer. Confirm that the bundled installer uses the same installation directory and that the finished installation works on your system.

## Repository contents

This repository is for the build script and documentation. Keep `Everything/`, executables, disc data and packaged installers local; they are excluded by `.gitignore`. Please respect the rights and distribution terms that apply to the files you obtain.
