var winconP = false;
var winconO = false;

function onUpdatePost(elapsed:Float):Void
{
	winconP = boyfriend.getFlag('winningIcon') ?? false;
	winconO = dad.getFlag('winningIcon') ?? false;

	if (playHUD.iconP2.animation.frameIndex == 1)
	{
		if (winconP)
		{
			playHUD.iconP1.animation.frameIndex = 2;
		}
	}
	else if (playHUD.iconP1.animation.frameIndex == 1)
	{
		if (winconO)
		{
			playHUD.iconP2.animation.frameIndex = 2;
		}
	}

	if ((boyfriend.getFlag('customColors') ?? false) == true)
	{
		colorP = boyfriend.getFlag('healthBarColor' + playHUD.iconP1.animation.curAnim.curFrame) ?? boyfriend.healthColour;
		playHUD.healthBar.setColors(null, Std.parseInt(colorP));
	}
	
	if ((dad.getFlag('customColors') ?? false) == true)
	{
		colorO = dad.getFlag('healthBarColor' + playHUD.iconP2.animation.curAnim.curFrame) ?? dad.healthColour;
		playHUD.healthBar.setColors(Std.parseInt(colorO), null);
	}
}