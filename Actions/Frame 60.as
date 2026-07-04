import flash.events.Event;//import events in order for them to work
import flash.events.MouseEvent;//events for buttons
import flash.media.SoundChannel;//media for pausing sounds
import flash.media.Sound;//events for playing sounds

stop();//stops app from moving to another scene automatically

var clickk:clickClass = new clickClass();//create variable for clicking sound when pressing on any button

btn1Home.addEventListener(MouseEvent.CLICK, fl_ClickToGoToAndStopAtFrame_12);//move to Home/Main menu
function fl_ClickToGoToAndStopAtFrame_12(event:MouseEvent):void
{
	clickk.play();//play clicking sound
	gotoAndStop(1);//scene frame for Home
}