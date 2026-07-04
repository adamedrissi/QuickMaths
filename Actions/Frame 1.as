import flash.events.Event; //import events in order for them to work
import flash.events.MouseEvent; //events for buttons
import flash.media.SoundChannel; //media for pausing sounds
import flash.media.Sound; //media for playing sounds

stop(); //stops app from moving to another scene automatically

var music: musicClass = new musicClass(); //create variables for background music
var musicChannel: SoundChannel = new SoundChannel(); //create variable for the music's channel in order for the music to be stopped

musicChannel = music.play(); //play background music
musicChannel.addEventListener(Event.SOUND_COMPLETE, StartMusic);
function StartMusic(e: Event): void //loop background music 
{
	musicChannel = music.play();
	musicChannel.addEventListener(Event.SOUND_COMPLETE, StartMusic);
}

var click: clickClass = new clickClass(); //create variable for clicking sound when pressing on any button

btnMute.addEventListener(MouseEvent.CLICK, muteSounds); //create mute button
function muteSounds(event: MouseEvent): void //function for muting background music
{
	SoundMixer.stopAll(); //mute all sounds
}

btnPlayGame.addEventListener(MouseEvent.CLICK, fl_ClickToGoToAndStopAtFrame_1); //move to Level 0
function fl_ClickToGoToAndStopAtFrame_1(event: MouseEvent): void {
	click.play(); //play clicking sound
	musicChannel.stop(); //stop music once leaving the scene as it collides with other sounds in other scenes
	gotoAndStop(10); //scene frame for Level 0
}

btnInstructions.addEventListener(MouseEvent.CLICK, fl_ClickToGoToAndStopAtFrame_2); //move to Instructions page 1
function fl_ClickToGoToAndStopAtFrame_2(event: MouseEvent): void {
	click.play(); //play clicking sound
	musicChannel.stop(); //stop music once leaving the scene as it collides with other sounds in other scenes
	gotoAndStop(50); //scene frame for Instructions 1
}

btnCredits.addEventListener(MouseEvent.CLICK, fl_ClickToGoToAndStopAtFrame_3); //move to Credits page
function fl_ClickToGoToAndStopAtFrame_3(event: MouseEvent): void {
	click.play(); //play clicking sound
	musicChannel.stop(); //stop music once leaving the scene as it collides with other sounds in other scenes
	gotoAndStop(60); //scene frame for Credits
}