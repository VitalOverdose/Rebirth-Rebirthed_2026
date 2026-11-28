# ReBirth ReBirthed 2026

![ReBirth RB-338 interface](RR2026.png)

ReBirth RB-338 helped put a virtual studio on the desktop, bringing the sound and hands-on spirit of classic drum machines and bass synths to a whole generation of music makers. This little project is a tribute to that piece of music-making history: an Inno Setup script for bringing together ReBirth 2.0.1 and a community no-CD patch in one Windows installer that you can build yourself.

Huge thanks to **Propellerhead Software** for creating ReBirth, and to **[TheKikGen](https://github.com/TheKikGen/REBIRTH-NOCD)** for the no-CD patch and the work that helps keep ReBirth usable on modern Windows. The patch also addresses the old Windows Help screen that can cause a crash on first launch. Please visit the original repository for its instructions, updates and full credit.

Thanks also to whoever prepared and shared the ReBirth download linked by the patch project. Your work makes it much easier for people to revisit this classic. We haven't been able to verify the package creator's name, so if you know who should be credited, please let us know.

## How to build your windows 64 installer
So you will be downloading 3 things
- the zip containing the cutdown rebirth original install files
- The entire patch repository No-CD patch forom Git (props to the guys who put this together)
- Ino Setup : this is a install builder which i have made a script for thats going to make you a single exe file to install Rebirth on win 64. Its called Rebirth_Setup.iss
- Rebirth_Setup.iss is basically a set of instructions for "ino setup" on how to build your installer and bypass the CD check (its expecting rebirth to be run from a cd) the original rebirth does when it loads up

To start make yourself a empty folder you put your project files into. Call it whatever, the names not important.

## Downloads

- **ReBirth files:** [Google Drive download folder](https://drive.google.com/drive/folders/1muEbBjOEPWV8sfCPhCAeE2MOysGMLiUH?usp=sharing), linked directly from TheKikGen's README. Look there for the ReBirth package; the build expects the 64-bit installer and the two disc data files listed below.
- **No-CD patch:** [TheKikGen/REBIRTH-NOCD](https://github.com/TheKikGen/REBIRTH-NOCD). Download the repository files, including the launcher executables.
- **Build tool:** [Inno Setup](https://jrsoftware.org/isinfo.php).

The Drive link is a folder, not a verified direct link to a particular ZIP. ReBirth, its disc data, the patch binaries and the finished installer are not included in this repository.

## Build the installer

1. Install Inno Setup and download this repository.
2. Create an `Everything` folder alongside `Rebirth_Setup.iss`. Place the following files inside it, using these exact names:
   - `ReBirth RB-338 2.0.1 Installer (64-bit).exe`
   - `RB20FUL.DAT`
   - `RB20UPD.DAT`
   - `rebirth.ico`
3. Put the contents of the downloaded no-CD patch repository in `Everything\REBIRTH-NOCD-main\`, including `rblaunch.bat` and the patch launcher files.
4. Open `Rebirth_Setup.iss` in Inno Setup and compile it. The resulting `ReBirth_RB-338_Complete_Setup.exe` is written alongside the script.
5. Run the resulting installer as an administrator and follow the bundled ReBirth setup. Launch ReBirth using the Start menu shortcut.

The patch author recommends disabling Windows compatibility mode for the ReBirth files. See the [original patch instructions](https://github.com/TheKikGen/REBIRTH-NOCD) for details.

**Display tip:** If ReBirth's interface looks too small, try increasing Windows display scaling to 150–200%, depending on your monitor size and resolution. You can adjust this under **Settings → System → Display → Scale**.

The script copies the DAT and patch files before launching the bundled installer. Confirm that the bundled installer uses the same installation directory and that the finished installation works on your system.

## Repository contents

This repository is for the build script and documentation. Keep `Everything/`, executables, disc data and packaged installers local; they are excluded by `.gitignore`. Please respect the rights and distribution terms that apply to the files you obtain.
