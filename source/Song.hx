import flixel.FlxG;
import flixel.sound.FlxSound;

class Song
{
	public var id(default, null):String;

	public var audio:FlxSound;

	public function new(id:String)
	{
		id = id.toLowerCase();

		this.id = id;

		audio = new FlxSound().loadEmbedded('assets/songs/$id/Song.ogg');
	}

	public function update()
	{
		audio.volume = FlxG.sound.volume;
	}
}
