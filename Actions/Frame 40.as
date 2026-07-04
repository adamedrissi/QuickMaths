import flash.events.Event;//import events in order for them to work
import flash.events.MouseEvent;//events for buttons
import flash.media.SoundChannel;//media for pausing sounds
import flash.media.Sound;//media for playing sounds

stop();//stops app from moving to another scene automatically

var clicked:clickClass = new clickClass();//create variable for clicking sound when pressing on any button

var congratulations:congratulationsClass = new congratulationsClass();//create variables for background music
var congratulationsChannel:SoundChannel = new SoundChannel();//create variable for the music's channel in order for the music to be stopped

congratulationsChannel = congratulations.play();//play background music
congratulationsChannel.addEventListener(Event.SOUND_COMPLETE,LoopingMusic);
function LoopingMusic(e:Event):void//loop background music 
{
	congratulationsChannel = congratulations.play();
	congratulationsChannel.addEventListener(Event.SOUND_COMPLETE,LoopingMusic);
}

btn3Home.addEventListener(MouseEvent.CLICK, fl_ClickToGoToAndStopAtFrame_10);//move to Home/Main menu
function fl_ClickToGoToAndStopAtFrame_10(event:MouseEvent):void
{
	congratulationsChannel.stop();//stop music once leaving the scene as it collides with other sounds in other scenes
	clicked.play();//play clicking sound
	gotoAndStop(1);//scene frame for Home
}

btnSh.addEventListener(MouseEvent.CLICK, shSounds);//create mute button
function shSounds(event:MouseEvent):void//function for muting background music
{
	SoundMixer.stopAll();//mute all sounds
}