package;

import openfl.display.Window;
import openfl.display.Sprite;

class Main extends Sprite
{

	var mainWindow:Window;
	var secondWindow:Window;

	var coloredRectMain:ColoredRect;
	var coloredRectSecond:ColoredRect;

	public function new()
	{
		super();

		mainWindow = cast(stage.application.windows[0], Window);
		secondWindow = cast(stage.application.windows[1], Window);

		coloredRectMain = new ColoredRect( 100,100,0x00ff00,1);
		coloredRectSecond = new ColoredRect( 100,100,0xff0000,1);

		mainWindow.stage.addChild(coloredRectMain);
		secondWindow.stage.addChild(coloredRectSecond);
	}
}

class ColoredRect extends Sprite {
	public function new(_width:Float, _height:Float, _color:UInt, _alpha:Float) {
		super();

		this.graphics.beginFill(_color, _alpha);
		this.graphics.drawRect(0, 0, _width, _height);
		this.graphics.endFill();
	}
}