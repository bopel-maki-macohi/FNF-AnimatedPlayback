import flixel.FlxG;
import tools.IntFlxSignal;

class Conductor
{
	public static var instance:Conductor;

	public function new() {}

	public function reset(bpm:Float)
	{
		this.bpm = bpm;

		step = 0;
		beat = 0;
		time = 0;

		changeStep = 0;
		changeTime = 0;
	}

	public var beat:Int = 0;
	public var beatHit:IntFlxSignal = new IntFlxSignal();

	public var step:Int = 0;
	public var stepHit:IntFlxSignal = new IntFlxSignal();
	public var changeStep:Int = 0;

	public function update()
	{
		final lastBeat:Int = beat;
		final lastStep:Int = step;

		step = changeStep + Math.floor((time - changeTime) / stepCrochet);
		beat = Math.floor(step / 4);

		if (lastStep != step)
			stepHit.dispatch(step);
		if (lastBeat != beat)
			beatHit.dispatch(beat);

        FlxG.watch.addQuick('time', time);
        FlxG.watch.addQuick('beat', beat);
        FlxG.watch.addQuick('step', step);
        FlxG.watch.addQuick('bpm', bpm);
	}

	public var time:Float = 0;
	public var changeTime:Float = 0;

	public var bpm(default, set):Float;

	function set_bpm(bpm:Float):Float
	{
		if (this.bpm == bpm)
			return bpm;

        this.bpm = bpm;

		changeTime = time;
		changeStep = step;

		return bpm;
	}

	public var crochet(get, never):Float;

	function get_crochet():Float
		return (60 / bpm) * 1000;

	public var stepCrochet(get, never):Float;

	function get_stepCrochet():Float
		return crochet / 4;
}
