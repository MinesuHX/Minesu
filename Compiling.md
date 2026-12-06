# Compiling
To build the software, it has to be compiled first.

## Requirements:
- [Haxe](https://haxe.org/download/)
- [HaxeFlixel](https://haxeflixel.com/documentation/install-haxeflixel/)

As HaxeFlixel is a haxelib, you can easily type: `haxelib install haxeflixel` to install it. It also installs its own required libraries (such as `lime` and `openfl` so you don't have to!)

### System specific requirements
    - Windows
        - Windows requires [Microsoft Visual Studio](https://visualstudio.microsoft.com/) to compile, Visual Studio 2019 was used to compile this, but newer or older versions may work as well.
            - To get started, install a version of Visual Studio Community, and then go to modify your installation.
            - In Workloads, select "Desktop development with C++" under "Desktop & Mobile."
            - In "Individual components," install the a version of MSVC, the Windows SDK. The latest versions are recommended.
            - Installing these may take a couple gigabytes of storage, so you may need to wait.
            
    - Linux
        - There are no known requirements. 

    - macOS
        - macOS 10.13 High Sierra or higher is required to compile it by default.
        - For external development tools, there are none that are known to be required, however, `xcode-tools` (command-line tool) might be helpful.
            - However I can't confirm as the version of macOS I have installed is too old to compile Haxe code.

## Compiling
The average computer should be powerful enough to compile Minesu at a reasonable speed.

To start, open your terminal.
- On Windows, it's under "Windows System" as "Command Prompt" in the Start Menu.
    - ![WindowsCompilationRequirements](https://raw.githubusercontent.com/MinesuHX/Minesu/refs/heads/main/documentation/Visual%20Studio%20Requirements%20for%20Windows%20Compilation.png "Windows Compilation Requirements")
- On macOS, it should be under "Utilities" as simply "Terminal.app"
- Linux distros have many different types of terminal apps, so I shouldn't have to explain that here as most Linux users should know how to do that.

Once you've opened up the terminal, type the following: ```lime test ``` and then your system of choice after it. Such as ```lime test windows```
Platforms include:
- `windows` for Windows
- `linux` for Linux deriatives. Best to be performed on an Ubuntu-based distro.
- `mac` or `macOS` for users with a Mac machine.
- `hl` for those willing to compile to Hashlink, which compiles very fast but has it's small issues.
    - Hashlink however is not compiled natively, and runs within a virtual machine provided by Haxe, so it compiles quickly but isn't suitable for distibuting. It's a good last resort just in case you can't compile natively for whatever reason.

You're also able to put flags at the end of the command. Supported compile flags include:
-   `debug` - Compiles in debug mode. Which in HaxeFlixel comes with some extra features.
- `Dexp` - Enables experimental features. None are included at the moment.

## Extra

There may be some steps abscent, feel free to add any!
I also recommend looking at the answer for this: https://gamebanana.com/requests/20895 for regards to Windows compilation!
