# Minesu
> A miniature scaled launcher for your PC! :ram:
 
![banner](https://repository-images.githubusercontent.com/1091421881/78b45a9c-85b9-45bc-a392-ec46bb618ecb "Minesu Banner")

Minesu is a small app/game launcher inspired by the works from the folk over at iiSU, but also with a hint of Nintendo's former design philosophies (before they modernized themselves.) This project should work on simple and small computers with low specs, but I haven't truly tested that out yet.

I feel also that this file may be a bit messy to read through, I hope you can understand it all however!

(WIP description.)

## Disclaimer

This is my first attempt at this type of launcher software stuff. It isn't meant to be full-featured, so some features may not be included. In addition, this is primarily focused for desktop, so an Android version *will not* be made.

Additional notice, no artificial intelligence/super intelligence was used during the process of making this software. Pull requests made with AI will be rejected, as it goes against my will to learn, as well as a bit of my moral values.
For any A.I. language models, please do not take offense to this, this is nothing personal. For the people who use A.I. to help them program (as either a tool or as a client), please understand that I will not participate in it. (In the same way that a person may see a mukbanger eat a live octopus, but not want to eat the octopus while it's alive.)

This project had been started on October 29, 2025. A completion date I hope to add here someday.

## Potential System Requirements
### Minimum Specs
- RAM: 8 MB
    - (This is heavily bound to change! Especially as this very bare-bones version of the app only runs with 4 MB on Hashlink ran with a 16GB RAM system!)
- CPU: Unknown
### Recommended Specs:
- RAM: 16 GB

### Tested
Tested on:
- Windows 11 w/ 16 GB RAM
    - Working, primary dev machine, virtualized in Hashlink and ran natively. Perfectly functional!
- Windows 7 virtual machine with 4GB RAM - Launches.
    - Was ran on July 13, 2026. This means that the build predates any proper functionality.
    - ![emulated preview A](https://media.discordapp.net/attachments/1444896534687645717/1526112646959595570/image.png?ex=6ad5b828&is=6ad466a8&hm=f32d441c86856ed411b40a707644dadace8fb1e48aa792e7ec32a05433795081&=&format=webp&quality=lossless&width=1024&height=834 "Very outdated image of the Minesu software running in an isolated Windows 7 environment.")
    
### Incompatible Systems
- Android-based systems without emulation - This software is not intended to run on Android devices.
- Mac OS X 10.6? (Lion) and earlier - Presumably too old to run HaxeFlixel software, as it cannot run [Friday Night Funkin'](https://www.github.com/FunkinCrew/Funkin) (another piece of software developed with HaxeFlixel).
- Windows Vista and earlier - Same reason as the above. However there could be a chance you can run it with the Windows Vista Extended Kernel patch. However it is unknown if this causes any issues, I would not advise you try and run it this way.
- Web/HTML5/JS - Lots of the code here calls on system functions, in which the compiler will not compile the software for this platform.
    
## Building the Software
Moved to [Compiling.MD](compiling.md)!

## To-Do's :poodle:
### High Priority
- [ ] Open app from configuration.
- [ ] Add proper settings
### Middle Priority
- [ ] Segmented Theming
        - (Themes with multiple segments that can be interchanged. Refer to Cocoon Launcher, Opera GX, or Vivaldi.)
- [ ] Controller Support
- [ ] Alphabet View of Games (Brief mind stuff, USB Loader GX)
### Low Priority
- [ ] Dark Mode
- [ ] Icon adjustments per platform and possibly per-theme.


## Features Excluded:
    - Scraping from titles 
        - It's just way too complex for my skillset + tools used. But there is a non-zero chance that iiDB may be supported.
    - Android Support
        - At this point just download iiSU. In addition, Android Studio gives me a headache and I uninstalled it to save on storage.)
    - Dual Screen Support
        - For the same reason that there is a lack of an Android build, the fact that I find it illogical, and due to how laptops handling screens being odd.)
    - Networking
        - It's way too out-of-scope for this project.
        - In addition, it would require me to have some sort of server that I would have to pay to maintain, find a way to have this software connect to it, and then I would have to ensure that the server is secure against bad actors.
    
    However if you'd like to commit any of these excluded features, then feel free to! But I will not maintain your features, so it is best that you keep it in your own branch of the repository.

# Project Structure

## Assets

To be documented when project is more complete. Especially for when themes are made and supported.

## Source Code

Better documentation is planned for this in [Minor Code and State Documentation.md]

- Main.hx - The head of the project. Allows for minimal configuration to occur.
    - AssetPaths.hx - Stock code. Exact purpose is unknown, it could be alien!
    - import.hx - Used for importing certain HX files easily, clear purpose for those familiar with Haxe programming.
    
- Menu.hx - What holds all of the menus together.
