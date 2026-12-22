var taunt:FlxSound;

function onLoad()
{
	taunt = FlxG.sound.load(Paths.sound('special', null, PathsTestMode.LOOSE));
}

function onUpdatePost(elapsed:Float):Void
{
	if (inCutscene || cpuControlled) return;

	if (controls.NOTE_TAUNT_P)
	{
		boyfriend.playAnim('goober', true);
		boyfriend.specialAnim = boyfriend.holding = true;
		taunt.play(true);
	}
}

function goodNoteHitPre(note)
{
	if (note.noteType == 'Hey!')
	{
		boyfriend.playAnim('goober', true);
		boyfriend.specialAnim = true;
		note.noAnimation = true;
		taunt.play(true);
	}
}