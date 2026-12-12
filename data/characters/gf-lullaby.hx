function onUpdate(elapsed:Float):Void
{
	if (health > 0.5)
	{
		parent.idleSuffix = '';
	}

	if (health <= 0.5)
	{
		parent.idleSuffix = '-midHealth';
	}

	if (playHUD.iconP1.animation.frameIndex == 1)
	{
		parent.idleSuffix = '-lowHealth';
	}
}