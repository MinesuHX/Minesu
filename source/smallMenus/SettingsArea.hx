package smallMenus;
import flixel.FlxSubState;

/* FlxG, FlxSprite, and FlxState are in import.hx*/

//import flixel.FlxCamera; // So I can have the options in a "contained" area.
//import flixel.util.FlxColor; // For the reference box and text. //

import haxe.ui.core.Component;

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

			var main = haxe.ui.ComponentBuilder.fromFile("assets/data/settings.xml");
			add(main);
			// https://github.com/haxeui/haxeui-core#adding-components-from-markup
	}

	override function update(elapsed:Float){
		super.update(elapsed);
	}

	private function closeSub():Void{close();	}

}
