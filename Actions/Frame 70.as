import flash.events.Event; //import events in order for them to work
import flash.events.MouseEvent; //events for buttons
import flash.media.SoundChannel; //media for pausing sounds
import flash.media.Sound; //media for playing sounds

stop(); //stops app from moving to another scene automatically

var clickings: clickClass = new clickClass(); //create variable for clicking sound when pressing on any button

btn2ome.addEventListener(MouseEvent.CLICK, fl_ClickToGoToAndStopAtFrame_14); //move to Home/Main menu
function fl_ClickToGoToAndStopAtFrame_14(event: MouseEvent): void {
	clickings.play(); //play clicking sound
	gotoAndStop(1); //scene frame for Home
}

btnPrevious.addEventListener(MouseEvent.CLICK, fl_ClickToGoToAndStopAtFrame_15); //move to Instructions page 1
function fl_ClickToGoToAndStopAtFrame_15(event: MouseEvent): void {
	clickings.play(); //play clicking sound
	gotoAndStop(50); //scene frame for Instructions 1
}