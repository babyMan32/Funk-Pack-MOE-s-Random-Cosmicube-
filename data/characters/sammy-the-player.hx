using StringTools;

var taunt:FlxSound;

var specialMoment = false;

var heIsFuckingDead = false;

function onLoad()
{
	taunt = FlxG.sound.load(Paths.sound('samming_it', null, PathsTestMode.LOOSE));
}

function onCreatePost()
{
	if (gf?.curCharacter?.contains('nene'))
	{
		parent.playAnim('sammyjon', true);
		parent.specialAnim = true;
		specialMoment = true;
	}

	if (dad.curCharacter == boyfriend.getFlag('variants')?.monotone)
	{
		parent.playAnim('sammyjon', true);
		dad.playAnim('sammyjon', true);
		parent.specialAnim = true;
		dad.specialAnim = true;
		specialMoment = true;
	}

	parent.useRenderTexture = true;
}

function onUpdatePost(elapsed:Float):Void
{
	if (inCutscene || cpuControlled) return;

	if (controls.NOTE_TAUNT_P)
	{
		taunt.play(true);

		if (parent.getAnimName() != 'sammyjon')
		{
			parent.playAnim('sammyjon', true);
			parent.specialAnim = parent.holding = true;
		}
	}

	if (controls.NOTE_TAUNT_R && parent.getAnimName() == 'sammyjon' && !specialMoment)
	{
		parent.specialAnim = false;
		parent.dance(true);
	}
}

function goodNoteHitPre(note)
{
	if (note.noteType == 'Hey!')
	{
		parent.playAnimForDuration('sammyjon', 0.6);
		parent.specialAnim = true;
		note.noAnimation = true;
		taunt.play(true);
	}

	if (specialMoment) specialMoment = false;
}

function onEvent(name, value1, value2)
{
	switch (name)
	{
		case 'Play Animation':
			switch (value1)
			{
				case 'singLEFTmiss':
					parent.playAnimForDuration('singLEFTmiss-alt', 2.2, true);

					if (FlxG.random.bool(100))
					{
						health = 0.000000001;
						parent.stunned = true;
						heIsFuckingDead = true;
						parent.skipDance = true;

						stage.remove(boyfriendGroup, true);
						stage.insert(stage.members.indexOf(dadGroup), boyfriendGroup);
					}
			}

		case 'Legacy':
			switch (value1)
			{
				case 'W Duet':
					if (!heIsFuckingDead) return;

					FlxG.signals.postUpdate.addOnce(function() {
						FlxTween.cancelTweensOf(parent);
					});

				case 'L Duet':
					if (!heIsFuckingDead) return;

					FlxG.signals.postUpdate.addOnce(function() {
						FlxTween.cancelTweensOf(parent);
					});
			}
	}
}

function onSpawnNote(note)
{
	if (!heIsFuckingDead) return;

	if (note.lane != 0) return;

	note.ignoreNote = true;
}