var scaredVar = null;

function onCreatePost()
{
	if (PlayState.SONG.song != 'Neurotic Pogo Mix') return;

	scaredVar = boyfriend.getFlag('variants')?.defeatScared;

	if (scaredVar != null) addCharacterToList(scaredVar, 0);
}

function onBeatHit()
{
	if (PlayState.SONG.song != 'Neurotic Pogo Mix') return;

	if (curBeat == 116)
	{
		if (scaredVar != null) changeCharacter(scaredVar, 0);
	}
}