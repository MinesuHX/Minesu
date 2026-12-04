package smallMenus;

/* FlxG and FlxSprite are in import.hx*/
import flixel.FlxSubState;
import flixel.group.FlxGroup.FlxTypedGroup;
import flixel.group.FlxSpriteGroup;
import smallMenus.MenuIcon;


import GlobalVariables.*;


// For the bar variables.
//import Menu;

class HomeMesu extends FlxSubState
{

var horizPositions:Array<Int> = [141, 341, 541, 741, 941, 1141];
var verticPositions:Array<Int> = [302, 502, 702, 902];
var columns:Int = 6;
var rows:Int = 4;

var iconSlot:FlxSprite;
var curMadeSelectionIcons:FlxTypedGroup<MenuIcon>; // These both have to be changed, whoops!

var homeLayout = haxe.Json.parse(sys.io.File.getContent('external/games/home_layout.json'));
var menuArrange:Array<String>;
var layout_xPosition_Before_Recount:Int = 0; // if position needed in the layout is larger than the amount of columns then it should wrap back to 0 by adding the column amount fo this variable and subtracting the position of an entry and this to get a position in the horizPositions' var and verticPositions too somehow
var layout_yPosition_Before_Recount:Int = 0; // I think I'll use this simialry or in conjunction with the other, but I don't know.

// Bottom Menu Bar
		var systemBar:FlxSprite;
		var barText:FlxText;
		var defaultBarText:String = "Use your inputs to traverse! (WIP)";
		var currentBarText:String;

	public function new()
	{
		super();
	}

	override function create()
	{
		super.create();

		//menuArrange:new(string);
		menuArrange = homeLayout.arrangement;
		columns = horizPositions.length;
		rows = verticPositions.length;

			curMadeSelectionIcons = new FlxTypedGroup<MenuIcon>();
			makeBlankSpaces();

			// To be redone.
				for (i in 0...menuArrange.length){

					var testPoop:MenuIcon;
					var xPos:Int;
					var yPos:Int;
					var currentIndex:Int;
					currentIndex = menuArrange.indexOf(menuArrange[i]);

					xPos = horizPositions[Std.int(currentIndex % columns) ];
					yPos = verticPositions[ Math.floor(currentIndex / columns)  ];

					testPoop = new MenuIcon( xPos - 31, yPos + 38,	menuArrange[i]);
					curMadeSelectionIcons.add(testPoop);
					if (curMadeSelectionIcons.members[i].isVisible == false){
						curMadeSelectionIcons.members[i].animate(1);
					}
				}

				add (curMadeSelectionIcons);


					systemBar = new FlxSprite();
					systemBar.loadGraphic("assets/images/bottom_bar.png");
					systemBar.scale.x = FlxG.width; // (This is good since the bar is a one pixel wide graphic.)
					systemBar.antialiasing = false;
					systemBar.updateHitbox();
					systemBar.screenCenter(X);
					systemBar.y = FlxG.height;

					barText = new FlxText(564, 1034, FlxG.width - 50); // x, y, width, replace Y-axis with a value based off of the distance in height.
					barText.text = Menu.nameTitle;
					barText.setFormat(GlobalVariables.defaultFont, 24, GlobalVariables.mainColor);
					barText.screenCenter(X);
					barText.antialiasing = true;
					barText.alignment = CENTER;
					barText.updateHitbox();
					barText.text = defaultBarText;

				add(systemBar);
				add(barText);

				enterBar();

	}

	override function update(elapsed:Float){

		super.update(elapsed);

		for (h in 0...curMadeSelectionIcons.members.length){
			if (FlxG.mouse.overlaps(curMadeSelectionIcons.members[h]))
				curMadeSelectionIcons.members[h].border.animation.play("select");
			else
				curMadeSelectionIcons.members[h].border.animation.play("idle");
		}

		for (i in 0...curMadeSelectionIcons.members.length){
			if (FlxG.mouse.overlaps(curMadeSelectionIcons.members[i]))
				curMadeSelectionIcons.members[i].border.animation.play("select");
			else
				curMadeSelectionIcons.members[i].border.animation.play("idle");
		}

		/*if (FlxG.keys.justPressed.Q || FlxG.keys.justPressed.E)
				{
						//menuPrimaryButtons.members[menuTab + 1].animation.play("idle");
						//pageSwitch(1, false);
						closeSub();
				}*/


	}

	public function smoothExit(){
		for (i in 0...menuArrange.length){

					var currentIndex:Int;
					currentIndex = menuArrange.indexOf(menuArrange[i]);
					if (curMadeSelectionIcons.members[i].isVisible == true){
						curMadeSelectionIcons.members[i].animate(2);
					}
				}

		close();
	}

	function makeBlankSpaces(){ // Note: I wonder if I could put this into the MenuIcon place.
		for (h in 0...verticPositions.length){
				for (i in 0...horizPositions.length){
					iconSlot = new FlxSprite();
					iconSlot.loadGraphic("assets/images/menuBody/mainMenu/Blank Icon.png");
					iconSlot.x = horizPositions[i]  - 31;
					iconSlot.y = verticPositions[h] + 38;
					iconSlot.updateHitbox();
					add(iconSlot);
				}
			}
	}

	function enterBar(){

		// Bar summoning code.
			FlxTween.tween(systemBar, { y: (FlxG.height  - systemBar.height) }, 1, {
						type: FlxTweenType.ONESHOT,
						ease: FlxEase.cubeOut	});
						systemBar.updateHitbox();

				FlxTween.tween(barText, { y: (FlxG.height  - (barText.height * 2)) }, 1, {
						type: FlxTweenType.ONESHOT,
						ease: FlxEase.cubeOut});

	}

}
