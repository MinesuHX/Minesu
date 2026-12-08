package smallMenus;
import flixel.FlxSubState;

/* FlxG, FlxSprite, and FlxState are in import.hx*/

//import flixel.FlxCamera; // So I can have the options in a "contained" area.
//import flixel.util.FlxColor; // For the reference box and text. //

import haxe.ui.Toolkit;
import haxe.ui.*;
import haxe.ui.components.*;
import haxe.ui.containers.*;

import haxe.ui.containers.VBox;
import haxe.ui.events.MouseEvent;

import haxe.ui.core.Component;
import haxe.ui.macros.ComponentMacros; // Refer to line 78.
//@:build(haxe.ui.ComponentBuilder.build('assets/data/settings.xml'))
class SettingsArea extends FlxSubState
{
//var focusItemCamera:FlxCamera; // thank goodness i've used flxcameras in a project before since i dont wanna re-learn it

	public function new()
	{
		super();
	}

	override function create()
	{
		super.create();

		/*var deg:FlxText;
				deg = new FlxText((FlxG.width - 600), 270, 500); // x, y, width
				deg.text = "Settings?"; // Very convinient...
				deg.setFormat("FOT-RodinBokutohPro-B.otf", 25, 0xff403a46);
				deg.antialiasing = true;
				deg.updateHitbox();
				add(deg);
		*/
		/*//focusItemCamera = new FlxCamera(FlxG.width / 4, FlxG.height / 4);
		focusItemCamera = new FlxCamera(1920, 809);
		focusItemCamera.bgColor = FlxColor.TRANSPARENT;
		add(focusItemCamera);
		FlxG.cameras.add(focusItemCamera, false);*/
		/* Notes:
		Area size: 1920 X 809 due to redesigning.
		Capsule position in relation starts at 168, 31.
		Capsules are 1123x118 (dropshadow included)
		Capsule Y difference is 150. (0, 150, 300, etc.)
			Setting button position in relation: 777, 15
			Setting button: Fot Bold (As is the default font.)
		*/
		// Note: refer to this monstrosity for refernce: https://github.com/ShadowMario/FNF-PsychEngine/blob/5c67ced49e5a98535298a6daa3f8f4ec79ac8399/source/states/CreditsState.hx#L40


		// Notice: the code above was meant to be for a different version of the Settings menu. One not as good as this.
		// The below code is for the current version of the settings menu!

		 //var view = new MakerHUD(); add(view);

		 // Shoutouts to: https://canary.discord.com/channels/162395145352904705/565569107701923852/1548223090419310674, much better than the official method on the HUI-Flixel page!!!
		// Extra shoutouts to: https://github.com/haxeui/haxeui-core#adding-components-from-markup Super useful!!!

			/*var app = new HaxeUIApp();
			app.ready(function() {
				//var xml = sys.io.File.getContent("assets/data/settings.xml");
				 //var main:Component = ComponentBuilder.fromFile(xml);
				//var main = haxe.ui.ComponentBuilder.fromFile("assets/data/settings.xml");
					// To-Do: find a way to make it load a softcoded file not included at runtime, for those who want to include their own.
				//app.addComponent(main);
				app.start();
			});*/

			var app = new HaxeUIApp();
			app.ready(
				function() {
					var main = ComponentMacros.buildComponent("assets/data/settings.xml"); // Deprecated, but this code was too much to get working so I can't be bothered to change it.
					//app.addComponent(main);
					add(main);
					//app.style.backgroundAlpha = 0; // We wingin' it! -- https://stackoverflow.com/questions/32150621/can-i-use-haxeui-with-haxeflixel
					//app.setComponentIndex(backgroundAlpha, 0);
					//app.style.backgroundOpacity = 0.01;
					app.start();
				}
			); // SCREW IT, WE BALL USING THE CODE FROM THE HAXEUI-FLIXEL GITHUB REPOSITORY!!

			// https://canary.discord.com/channels/162395145352904705/565569107701923852/1368674703098642552
			/*
			var view = new MainView();
			add(view);
			*/

	}

	override function update(elapsed:Float){
		super.update(elapsed);
	}

	private function closeSub():Void{close();	}

}

class MakerHUD extends VBox {
    /*public function new() {
        super();
        button1.onClick = function(e) {
            button1.text = "Thanks!";
        }
    }

   // @:bind(button2, MouseEvent.CLICK)
    private function onMyButton(e:MouseEvent) {
        button2.text = "Thanks!";
    }*/
}
