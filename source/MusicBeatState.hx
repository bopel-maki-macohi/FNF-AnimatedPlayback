import flixel.FlxState;

class MusicBeatState extends FlxState
{
	public var conductor(get, never):Conductor;

	function get_conductor():Conductor
	{
		if (Conductor.instance == null)
			Conductor.instance = new Conductor();

		return Conductor.instance;
	}

	override public function new()
	{
		super();

		conductor.beatHit.add(onBeatHit);
		conductor.stepHit.add(onStepHit);
	}

	override function destroy()
	{
		super.destroy();

		conductor.beatHit.remove(onBeatHit);
		conductor.stepHit.remove(onStepHit);
	}

	public function onBeatHit(beat:Int) {}

	public function onStepHit(step:Int) {}
}
