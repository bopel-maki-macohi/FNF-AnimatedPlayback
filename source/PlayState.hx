class PlayState extends MusicBeatState
{
	public var song:Song;

	override public function create()
	{
		super.create();

		song = new Song('dadbattle');

		song.audio.onComplete = function()
		{
			Sys.exit(0);
		}
		conductor.bpm = 100;

		song.audio.play();
	}

	override public function update(elapsed:Float)
	{
		super.update(elapsed);

		conductor.time += elapsed * 1000;
		conductor.update();

		song.update();
	}
}
