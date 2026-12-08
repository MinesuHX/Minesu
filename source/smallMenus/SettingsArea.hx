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

		 //var view = new MakerHUD(); add(view);

		 // Shoutouts to: https://canary.discord.com/channels/162395145352904705/565569107701923852/1548223090419310674, much better than the official method on the HUI-Flixel page!!!
		// Extra shoutouts to: https://github.com/haxeui/haxeui-core#adding-components-from-markup Super useful!!!

			/*var main = ComponentMacros.buildComponent("assets/data/settings.xml");
				// Above was deprecated, but this code was too much to get working so I can't be bothered to change it.
			var app = new HaxeUIApp();
			app.ready(
				function() {
					add(main);
					app.start();
				}
			);*/ // SCREW IT, WE BALL USING THE CODE FROM THE HAXEUI-FLIXEL GITHUB REPOSITORY!!

			var main = haxe.ui.ComponentBuilder.fromFile("assets/data/settings.xml");
			//Screen.instance.addComponent(main);
			add(main);

			// https://canary.discord.com/channels/162395145352904705/565569107701923852/1368674703098642552
			/*
			var view = new MainView();
			add(view);

					//app.style.backgroundAlpha = 0; // We wingin' it! -- https://stackoverflow.com/questions/32150621/can-i-use-haxeui-with-haxeflixel
					//app.setComponentIndex(backgroundAlpha, 0);
					//app.style.backgroundOpacity = 0.01;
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
