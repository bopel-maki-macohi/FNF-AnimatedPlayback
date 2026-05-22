class PlayState extends MusicBeatState
{
	public var song:Song;

	override public function create()
	{
		super.create();

		song = new Song('dadbattle');
		song.audio.play();

		conductor.bpm = 100;
	}

	override public function update(elapsed:Float)
	{
		super.update(elapsed);

		conductor.time += elapsed * 1000;
		conductor.update();
	}
}
