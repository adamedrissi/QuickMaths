import flash.events.Event;//import events in order for them to work
import flash.events.MouseEvent;//events for buttons
import flash.media.SoundChannel;//media for pausing sounds
import flash.media.Sound;//events for playing sounds

stop();//stops app from moving to another scene automatically

var clickt:clickClass = new clickClass();//create variable for clicking sound when pressing on any button

btn2Home.addEventListener(MouseEvent.CLICK, fl_ClickToGoToAndStopAtFrame_11);//move to Home/Main menu
function fl_ClickToGoToAndStopAtFrame_11(event:MouseEvent):void
{
	clickt.play();//play clicking sound
	gotoAndStop(1);//scene frame for Home
}

btnInfo.addEventListener(MouseEvent.CLICK, fl_ClickToGoToAndStopAtFrame_13);//move to Instructions page 2
function fl_ClickToGoToAndStopAtFrame_13(event:MouseEvent):void
{
	clickt.play();//play clicking sound
	gotoAndStop(70);//scene frame for Instructions 2
}