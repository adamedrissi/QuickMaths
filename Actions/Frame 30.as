import flash.events.Event;//import events in order for them to work
import flash.events.MouseEvent;//events for buttons
import flash.utils.Timer;//utils package for countdown timer
import flash.media.SoundChannel;//media for pausing sounds
import flash.media.Sound;//media for playing sounds

var userR;//create variable for user response with numbers

stop();//stops app from moving to another scene automatically

var suspense:suspenseClass = new suspenseClass();//create variables for background music
var suspenseChannel:SoundChannel = new SoundChannel();//create variable for the music's channel in order for the music to be stopped

suspenseChannel = suspense.play();//play background music
suspenseChannel.addEventListener(Event.SOUND_COMPLETE,LoopMusic);
function LoopMusic(e:Event):void//loop background music 
{
	suspenseChannel = suspense.play();
	suspenseChannel.addEventListener(Event.SOUND_COMPLETE,LoopMusic);
}

var clicker:clickClass = new clickClass();//create variable for clicking sound when pressing on any button

btnHome2.addEventListener(MouseEvent.CLICK, fl_ClickToGoToAndStopAtFrame_8);//move to Home/Main menu
function fl_ClickToGoToAndStopAtFrame_8(event:MouseEvent):void
{
	suspenseChannel.stop();//stop music once leaving the scene as it collides with other sounds in other scenes
	clicker.play();//play clicking sound
	myTime.stop();//stop timer once leaving the scene to avoid errors or interrumptions as other scenes do not include this feature
	gotoAndStop(1);//scene frame for Home
}

btnM.addEventListener(MouseEvent.CLICK, muteBackground);//create mute button
function muteBackground(event:MouseEvent):void//function for muting background music
{
	SoundMixer.stopAll();//mute all sounds
}

btnI.addEventListener(MouseEvent.MOUSE_UP,ClickBtnI);//button for number 1
btnII.addEventListener(MouseEvent.MOUSE_UP,ClickBtnII);//button for number 2
btnIII.addEventListener(MouseEvent.MOUSE_UP,ClickBtnIII);//button for number 3
btnIV.addEventListener(MouseEvent.MOUSE_UP,ClickBtnIV);//button for number 4
btnV.addEventListener(MouseEvent.MOUSE_UP,ClickBtnV);//button for number 5
btnVI.addEventListener(MouseEvent.MOUSE_UP,ClickBtnVI);//button for number 6
btnVII.addEventListener(MouseEvent.MOUSE_UP,ClickBtnVII);//button for number 7
btnVIII.addEventListener(MouseEvent.MOUSE_UP,ClickBtnVIII);//button for number 8
btnIX.addEventListener(MouseEvent.MOUSE_UP,ClickBtnIX);//button for number 9
btnO.addEventListener(MouseEvent.MOUSE_UP,ClickBtnO);//button for number 0

function ClickBtnI(Event:MouseEvent):void//function for button 1
{
	trace(userR);//find value on output
	userR = 1;
	//append new input to existing text
	txtAnswers.text = (txtAnswers.text + userR);
	clicker.play();//play clicking sound when pressing button
}

function ClickBtnII(Event:MouseEvent):void//function for button 2
{
	trace(userR);//find value on output
	userR = 2;
	//append new input to existing text
	txtAnswers.text = (txtAnswers.text + userR);
	clicker.play();//play clicking sound when pressing button
}

function ClickBtnIII(Event:MouseEvent):void//function for button 3
{
	trace(userR);//find value on output
	userR = 3;
	//append new input to existing text
	txtAnswers.text = (txtAnswers.text + userR);
	clicker.play();//play clicking sound when pressing button
}

function ClickBtnIV(Event:MouseEvent):void//function for button 4
{
	trace(userR);//find value on output
	userR = 4;
	//append new input to existing text
	txtAnswers.text = (txtAnswers.text + userR);
	clicker.play();//play clicking sound when pressing button
}

function ClickBtnV(Event:MouseEvent):void//function for button 5
{
	trace(userR);//find value on output
	userR = 5;
	//append new input to existing text
	txtAnswers.text = (txtAnswers.text + userR);
	clicker.play();//play clicking sound when pressing button
}

function ClickBtnVI(Event:MouseEvent):void//function for button 6
{
	trace(userR);//find value on output
	userR = 6;
	//append new input to existing text
	txtAnswers.text = (txtAnswers.text + userR);
	clicker.play();//play clicking sound when pressing button
}

function ClickBtnVII(Event:MouseEvent):void//function for button 7
{
	trace(userR);//find value on output
	userR = 7;
	//append new input to existing text
	txtAnswers.text = (txtAnswers.text + userR);
	clicker.play();//play clicking sound when pressing button
}

function ClickBtnVIII(Event:MouseEvent):void//function for button 8
{
	trace(userR);//find value on output
	userR = 8;
	//append new input to existing text
	txtAnswers.text = (txtAnswers.text + userR);
	clicker.play();//play clicking sound when pressing button
}

function ClickBtnIX(Event:MouseEvent):void//function for button 9
{
	trace(userR);//find value on output
	userR = 9;
	//append new input to existing text
	txtAnswers.text = (txtAnswers.text + userR);
	clicker.play();//play clicking sound when pressing button
}

function ClickBtnO(Event:MouseEvent):void//function for button 0
{
	trace(userR);//find value on output
	userR = 0;
	//append new input to existing text
	txtAnswers.text = (txtAnswers.text + userR);
	clicker.play();//play clicking sound when pressing button
}

btnAC.addEventListener(MouseEvent.MOUSE_UP,ClickBtnAC);
function ClickBtnAC(Event:MouseEvent):void
{
	userR = "";//empty answer box
	// append new input to existing test
	txtAnswers.text= userR;
	clicker.play();//play clicking sound when pressing button
}

//Declare variables to store generated numbers
var myRandomNo1:Number;
var myRandomNo2:Number;
var genMthOpps:Array = new Array(4);//an array for 5 index
var mathOppSym:String;//To store maths operation
var correctAns:Number;//correct answer that is compared to user's answer
var QNumber//store count of questions
QNumber = 0//there are no questions before the user starts the level

var gongora:gongClass = new gongClass();//create variable for gong sound when finishing the level
var gongoraChannel:SoundChannel = new SoundChannel();//create variable for gong's channel to stop it from playing
//add action listener for your start/play button
btnBegin.addEventListener(MouseEvent.CLICK,genQues);//add action listener for your start/play button

var cDown:Number = 10;//set countdown to 10 seconds
var myTime:Timer = new Timer(1000, cDown);//set timer for 1000 intervals
txtTime.text = cDown.toString();//timer is set on/to text

myTime.addEventListener(TimerEvent.TIMER, cTimeDown);
function cTimeDown(e:TimerEvent):void//function for timer
{
	cDown--;//timer counts down
    txtTime.text = cDown.toString();//display time left
		if(cDown == 0)
		{
			cDown = 10;//timer is set to counting down from 10 again
			myTime.reset();//timer clears and resets
			myTime.start();//timer starts again
			
			txtDataValidations.text = ""//empty data validator
			txtDataValidat.text = ""//empty other data validator
			txtAnswers.text = ""//empty answer
			
			myRandomNo1 = 1 + Math.floor(Math.random()*12);//first random number will be generated as a whole number from 1 to 12
			myRandomNo2 = 1 + Math.floor(Math.random()*12);//second random number will be generated as a whole number from 1 to 12
			for(var countUp:Number = 0;countUp<4;countUp++)//all four maths operations available
			{
				genMthOpps[countUp] = Math.floor(Math.random()*4);//all four maths operations will be generated
				if(genMthOpps[countUp] == 0)//addition
				{
					mathOppSym = "+";
					correctAns = myRandomNo1 + myRandomNo2;
				}
				else if(genMthOpps[countUp] == 1)//substraction
				{
					while (myRandomNo1 < myRandomNo2)//first random number has to be larger than the second random number to give a positive result
					{
						myRandomNo1 = 1 + Math.floor(Math.random()*12);
						myRandomNo2 = 1 + Math.floor(Math.random()*12);
					}
					mathOppSym = "-";
					correctAns = Math.abs(myRandomNo1 - myRandomNo2);//ensures absolute value is received
				}
				else if(genMthOpps[countUp] == 2)//multiplication
				{
					mathOppSym = "x";
					correctAns = myRandomNo1 * myRandomNo2;
				}
				else if(genMthOpps[countUp] == 3)//division
				{
					while (myRandomNo1 % myRandomNo2 != 0)//modulus used to generate divisions that give a result with no remainder
					{
						myRandomNo1 = 1 + Math.floor(Math.random()*12);
						myRandomNo2 = 1 + Math.floor(Math.random()*12);
					}
					mathOppSym = "÷";
					correctAns = Math.floor(myRandomNo1 / myRandomNo2);//ensures whole value is received
				}
			}
		
		txtQues.text = myRandomNo1+""+mathOppSym+""+myRandomNo2;//question formula
		txtRes.text = correctAns.toString();//display answer
		QNumber = QNumber + 1;//every question has a new number, incrementing the count
		txtQNumber.text = QNumber.toString();//display question and its number
		if (QNumber == 10)//the last question is 10
		{
			btnBegin.removeEventListener(MouseEvent.CLICK,genQues);//a new question can't be generated
			btnChk.removeEventListener(MouseEvent.CLICK,chkAnswer);//the check answer function has to be removed as it works differently in the last question
			btnChk.addEventListener(MouseEvent.CLICK,pAnswer);//a new check function is implemented
			function pAnswer(Event:MouseEvent):void
			{
				clicker.play();//play clicking sound
				userAns = Number(txtRes.text)//user response is translated to a number value rather than just text to read input
				if (userAns > 999)//user answer cannot be over three digits
				{
					txtDataValidat.text = "Please enter a smaller number!"//data validation for number size
				}
				if (userAns == "")//user answer cannot be empty
				{
					txtDataValidations.text = "Please enter an appropriate answer!"//data validation for null value
				}
				if (correctAns == userAns)//user answer when entered must coincide with the correct answer to get a point
				{
					userPts = userPts + 1;//the score increments by one each time an answer is correct
					txtPts.text = userPts.toString();//display score
					trace(userPts);//find value on output
					celebrationChannel.stop();//applause stops if playing
					wrongChannel.stop();//buzzer stops if playing
					celebrationChannel = celebration.play();//applause plays as answer is correct
					gongoraChannel = gongora.play();//gong plays as level has finished
					txtDataValidations.text = ""//empty data validator
					txtDataValidat.text = ""//empty other data validator
					myTime.removeEventListener(TimerEvent.TIMER, cTimeDown);//timer is paused and never resumed unless level is restarted
					btnChk.removeEventListener(MouseEvent.CLICK,pAnswer)//no other answer can be entered
				}
				else//user answer does not match with correct answer
				{
					celebrationChannel.stop();//applause stops if playing
					wrongChannel.stop();//buzzer stops if playing
					wrongChannel = incorrect.play();//buzzer plays as answer is incorrect
					gongoraChannel = gongora.play();//gong plays as level has finished
					txtDataValidations.text = ""//empty data validator
					txtDataValidat.text = ""//empty other data validator
					myTime.removeEventListener(TimerEvent.TIMER, countTimeDown);//timer is paused and never resumed unless level is restarted
					btnChk.removeEventListener(MouseEvent.CLICK,pAnswer)//no other answer can be entered
				}
				if (userPts >= 5)//five points have to be scored in order to progress
				{
					txtEnding.text = "Congratulations! You've completed the game🥳"//congratulatory message
					btnEnd.addEventListener(MouseEvent.CLICK, fl_ClickToGoToAndStopAtFrame_9);//next button is unblocked
					function fl_ClickToGoToAndStopAtFrame_9(event:MouseEvent):void
					{
						suspenseChannel.stop();//stop music once leaving the scene as it collides with other sounds in other level
						clicker.play();//play clicking sound
						myTime.stop();//in case of the timer still working in the background interrumpting the function of other level
						gotoAndStop(40);//scene frame for Congratulations screen
					}
				}
				else if (userPts <= 4)//less than five points counts as a failure of the level
				{
					txtEnding.text = "Unlucky! Try Again😢"//warning message
				}
			}
		}
		}
}
//function to generate questions
function genQues(Event:MouseEvent):void
{
	clicker.play();//play clicking sound
	cDown = 10;//timer is set to counting down from 10 again
	myTime.reset();//timer clears and resets
	myTime.start();//timer starts again
	txtAnswers.text = ""//empty answer
	txtDataValidations.text = ""//empty data validator
	txtDataValidat.text = ""//empty other data validator
	//method to generate the two random questions. Maximum number generated is 12
	myRandomNo1 = 1 + Math.floor(Math.random()*12);//first random number will be generated as a whole number from 1 to 12
	myRandomNo2 = 1 + Math.floor(Math.random()*12);//second random number will be generated as a whole number from 1 to 12
	myTime.start();//timer starts again
	//decide which maths operation to perform based on number generated
	for(var countUp:Number = 0;countUp<4;countUp++)//all four maths operations available
	{
		genMthOpps[countUp] = Math.floor(Math.random()*4);//all four maths operations will be generated
		//check value generated
		if(genMthOpps[countUp] == 0)//addition
		{
			mathOppSym = "+";
			correctAns = myRandomNo1 + myRandomNo2;
		}
		else if(genMthOpps[countUp] == 1)//substraction
		{
			while (myRandomNo1 < myRandomNo2)//first random number has to be larger than the second random number to give a positive result
			{
				myRandomNo1 = 1 + Math.floor(Math.random()*12);
				myRandomNo2 = 1 + Math.floor(Math.random()*12);
			}
			mathOppSym = "-";
			correctAns = Math.abs(myRandomNo1 - myRandomNo2);//ensures absolute value is received
		}
		else if(genMthOpps[countUp] == 2)//multiplication
		{
			mathOppSym = "x";
			correctAns = myRandomNo1 * myRandomNo2;
		}
		else if(genMthOpps[countUp] == 3)//division
		{
			while (myRandomNo1 % myRandomNo2 != 0)//modulus used to generate divisions that give a result with no remainder
			{
				myRandomNo1 = 1 + Math.floor(Math.random()*12);
				myRandomNo2 = 1 + Math.floor(Math.random()*12);
			}
			mathOppSym = "÷";
			correctAns = Math.floor(myRandomNo1 / myRandomNo2);//ensures whole value is received
		}
		//addition, subtraction, multiplication and division are above
	}
//display question
txtQues.text = myRandomNo1+""+mathOppSym+""+myRandomNo2;//question formula
txtRes.text = correctAns.toString();//display answer
QNumber = QNumber + 1;//every question has a new number, incrementing the count
txtQNumber.text = QNumber.toString();//display question and its number
if (QNumber == 10)//the last question is 10
{
	btnBegin.removeEventListener(MouseEvent.CLICK,genQues);//a new question cannot be generated
	btnChk.removeEventListener(MouseEvent.CLICK,chkAnswer);//the check answer function has to be removed as it works differently in the last question
	btnChk.addEventListener(MouseEvent.CLICK,pAnswer);//a new check answer function is implemented
	function pAnswer(Event:MouseEvent):void
	{
		clicker.play();//play clicking sound
		userAns = Number(txtRes.text)//user response is translated to a number value rather than just text to read input
		if (userAns > 999)//user answer cannot be over three digits
		{
			txtDataValidat.text = "Please enter a smaller number!"//data validation for number size
		}
		if (userAns == "")//user answer cannot be empty
		{
			txtDataValidations.text = "Please enter an appropriate answer!"//data validation for null value
		}
		if (correctAns == userAns)//user answer when entered must coincide with the correct answer to get a point
		{
			userPts = userPts + 1;//the score increments by one each time an answer is correct
			txtPts.text = userPts.toString();//display score
			trace(userPts);//find value on output
			celebrationChannel.stop();//applause stops if playing
			wrongChannel.stop();//buzzer stops if playing
			celebrationChannel = celebration.play();//applause plays as answer is correct
			gongoraChannel = gongora.play();//gong plays as level has finished
			txtDataValidations.text = ""//empty data validator
			txtDataValidat.text = ""//empty other data validator
			myTime.removeEventListener(TimerEvent.TIMER, cTimeDown);//timer is paused and never resumed unless level is restarted
			btnChk.removeEventListener(MouseEvent.CLICK,pAnswer)//no other answer can be entered
		}
		else//user answer does not match with correct answer
		{
			celebrationChannel.stop();//applause stops if playing
			wrongChannel.stop();//buzzer stops if playing
			wrongChannel = incorrect.play();//buzzer plays as answer is incorrect
			gongoraChannel = gongora.play();//gong plays as level has finished
			txtDataValidations.text = ""//empty data validator
			txtDataValidat.text = ""//empty other data validator
			myTime.removeEventListener(TimerEvent.TIMER, countTimeDown);//timer is paused and never resumed unless level is restarted
			btnChk.removeEventListener(MouseEvent.CLICK,pAnswer)//no other answer can be entered
		}
		if (userPts >= 5)//five points have to be scored in order to progress
		{
			txtEnding.text = "Congratulations! You've completed the game🥳"//congratulatory message
			btnEnd.addEventListener(MouseEvent.CLICK, fl_ClickToGoToAndStopAtFrame_9);//next button is unblocked
			function fl_ClickToGoToAndStopAtFrame_9(event:MouseEvent):void
			{
				suspenseChannel.stop();//stop music once leaving the scene as it collides with other sounds in other level
				clicker.play();//play clicking sound
				myTime.stop();//in case of the timer still working in the background interrumpting the function of other level
				gotoAndStop(40);//scene frame for Congratulations screen
			}
		}
		else if (userPts <= 4)//less than five points counts as a failure of the level
		{
			txtEnding.text = "Unlucky! Try Again😢"//warning message
		}
	}
}
}

btnRetry.addEventListener(MouseEvent.CLICK, retryQuestions)//restart option to retry level from the first question
function retryQuestions(Event:MouseEvent):void//function to allow level to reset upon button input
{
	clicker.play();//play clicking sound
	cDown = 10;//timer is set to counting down from 10 again
	myTime.reset();//timer clears and resets
	myTime.start();//timer starts again
	txtAnswers.text = ""//empty answer
	txtDataValidations.text = ""//empty data validator
	txtDataValidat.text = ""//empty other data validator
	txtPts.text = ""//empty and reset score
	userPts = 0//score is reset
	txtEnding.text = ""//empty bottom message
	btnBegin.addEventListener(MouseEvent.CLICK,genQues);//add action listener for start/play button
	btnChk.addEventListener(MouseEvent.CLICK,chkAnswer);//add action listener for check answer button
	myTime.addEventListener(TimerEvent.TIMER, cTimeDown);//add action listener for countdown timer
	
	myRandomNo1 = 1 + Math.floor(Math.random()*12);//first random number will be generated as a whole number from 1 to 12
	myRandomNo2 = 1 + Math.floor(Math.random()*12);//second random number will be generated as a whole number from 1 to 12
	myTime.start();//start countdown timer
	//decide which math operation to perform based on number generated
	for(var countUp:Number = 0;countUp<4;countUp++)//all four maths operations available
	{
		genMthOpps[countUp] = Math.floor(Math.random()*4);//all four maths operations will be generated
		//check value generated
		if(genMthOpps[countUp] == 0)//addition
		{
			mathOppSym = "+";
			correctAns = myRandomNo1 + myRandomNo2;
		}
		else if(genMthOpps[countUp] == 1)//substraction
		{
			while (myRandomNo1 < myRandomNo2)//first random number has to be larger than the second random number to give a positive result
			{
				myRandomNo1 = 1 + Math.floor(Math.random()*12);
				myRandomNo2 = 1 + Math.floor(Math.random()*12);
			}
			mathOppSym = "-";
			correctAns = Math.abs(myRandomNo1 - myRandomNo2);//ensures absolute value is received
		}
		else if(genMthOpps[countUp] == 2)//multiplication
		{
			mathOppSym = "x";
			correctAns = myRandomNo1 * myRandomNo2;
		}
		else if(genMthOpps[countUp] == 3)//division
		{
			while (myRandomNo1 % myRandomNo2 != 0)//modulus used to generate divisions that give a result with no remainder
			{
				myRandomNo1 = 1 + Math.floor(Math.random()*12);
				myRandomNo2 = 1 + Math.floor(Math.random()*12);
			}
			mathOppSym = "÷";
			correctAns = Math.floor(myRandomNo1 / myRandomNo2);//ensures whole value is received
		}
	}
txtQues.text = myRandomNo1+""+mathOppSym+""+myRandomNo2;//question formula
txtRes.text = correctAns.toString();//display answer
QNumber = 1;//goes back to the first question
txtQNumber.text = QNumber.toString();//display question and its number
}

var userPts//create variable for score
userPts = 0//there are no points before the user answers any question

var userAns//create variable for user answer in user response

var celebration:cheerClass = new cheerClass();//create variable for the applause sound when getting a correct answer
var celebrationChannel:SoundChannel = new SoundChannel();//create variable for the applause's channel to stop it from playing

var wrong:errorClass = new errorClass();//create variable for the buzzer sound when getting an incorrect answer
var wrongChannel:SoundChannel = new SoundChannel();//create variable for the buzzer's channel to stop it from playing

btnChk.addEventListener(MouseEvent.CLICK,chkAnswer)//user needs to enter answer to check its accuracy
function chkAnswer(Event:MouseEvent):void//function for checking answer
{
	clicker.play();//play clicking sound
	userAns = Number(txtAnswers.text)//read input
	if (userAns > 999)//answers over three digits are not allowed
	{
		txtDataValidat.text = "Please enter a smaller number!"//data validation for number size
	}
	if (userAns == "")//user answer cannot be empty
	{
		txtDataValidations.text = "Please enter an appropriate answer!"//data validation for null value
	}
	if (correctAns == userAns)//compare user answer with correct answer
	{
		userPts = userPts + 1;//the score increments by one each time an answer is correct
		txtPts.text = userPts.toString();//display score
		trace(userPts);//find value on output
		
		celebrationChannel.stop();//applause stops if playing
		wrongChannel.stop();//buzzer stops if playing
		celebrationChannel = celebration.play();//applause plays as answer is correct
		
		cDown = 10;//timer is set to counting down from 10
		myTime.reset();//timer clears and resets
		myTime.start();//countdown timer starts
		
		txtAnswers.text = ""//empty answer
		txtDataValidations.text = ""//empty data validator
		txtDataValidat.text = ""//empty other data validator
		
		myRandomNo1 = 1 + Math.floor(Math.random()*12);//first random number will be generated as a whole number from 1 to 12
		myRandomNo2 = 1 + Math.floor(Math.random()*12);//second random number will be generated as a whole number from 1 to 12
		for(var countUp:Number = 0;countUp<4;countUp++)//all four maths operations available
		{
			genMthOpps[countUp] = Math.floor(Math.random()*4);//all four maths operations will be generated
			if(genMthOpps[countUp] == 0)//addition
			{
				mathOppSym = "+";
				correctAns = myRandomNo1 + myRandomNo2;
			}
			else if(genMthOpps[countUp] == 1)//substraction
			{
				while (myRandomNo1 < myRandomNo2)//first random number has to be larger than the second random number to give a positive result
				{
					myRandomNo1 = 1 + Math.floor(Math.random()*12);
					myRandomNo2 = 1 + Math.floor(Math.random()*12);
				}
				mathOppSym = "-";
				correctAns = Math.abs(myRandomNo1 - myRandomNo2);//ensures absolute value is received
			}
			else if(genMthOpps[countUp] == 2)//multiplication
			{
				mathOppSym = "x";
				correctAns = myRandomNo1 * myRandomNo2;
			}
			else if(genMthOpps[countUp] == 3)//division
			{
				while (myRandomNo1 % myRandomNo2 != 0)//modulus used to generate divisions that give a result with no remainder
				{
					myRandomNo1 = 1 + Math.floor(Math.random()*12);
					myRandomNo2 = 1 + Math.floor(Math.random()*12);
				}
				mathOppSym = "÷";
				correctAns = Math.floor(myRandomNo1 / myRandomNo2);//ensures whole value is received
			}
		}
		txtQues.text = myRandomNo1+""+mathOppSym+""+myRandomNo2;//question formula
		txtRes.text = correctAns.toString();//display answer
		QNumber = QNumber + 1;//every question has a new number, incrementing the count
		txtQNumber.text = QNumber.toString();//display question and its number
		if (QNumber == 10)//the last question is 10
		{
			btnBegin.removeEventListener(MouseEvent.CLICK,genQues);//a new question cannot be generated
			btnChk.removeEventListener(MouseEvent.CLICK,chkAnswer);//the check answer function has to be removed as it works differently in the last question
			btnChk.addEventListener(MouseEvent.CLICK,pAnswer);//a new check answer function is implemented
			function pAnswer(Event:MouseEvent):void
			{
				clicker.play();//play clicking sound
				userAns = Number(txtRes.text)//user response is translated to a number value rather than just text to read input
				if (userAns > 999)//user answer cannot be over three digits
				{
					txtDataValidat.text = "Please enter a smaller number!"//data validation for number size
				}
				if (userAns == "")//user answer cannot be empty
				{
					txtDataValidations.text = "Please enter an appropriate answer!"//data validation for null value
				}
				if (correctAns == userAns)//user answer when entered must coincide with the correct answer to get a point
				{
					userPts = userPts + 1;//the score increments by one each time an answer is correct
					txtPts.text = userPts.toString();//display score
					trace(userPts);//display value on output
					celebrationChannel.stop();//applause stops if playing
					wrongChannel.stop();//buzzer stops if playing
					celebrationChannel = celebration.play();//applause plays as answer is correct
					gongoraChannel = gongora.play();//gong plays as level has finished
					txtDataValidations.text = ""//empty data validator
					txtDataValidat.text = ""//empty other data validator
					myTime.removeEventListener(TimerEvent.TIMER, cTimeDown);//timer stops counting down
					btnChk.removeEventListener(MouseEvent.CLICK,pAnswer)//no other answer can be entered
				}
				else//user answer does not match with correct answer
				{
					celebrationChannel.stop();//applause stops if playing
					wrongChannel.stop();//buzzer stops if playing
					wrongChannel = incorrect.play();//buzzer plays as answer is incorrect
					gongoraChannel = gongora.play();//gong plays as level has finished
					txtDataValidations.text = ""//empty data validator
					txtDataValidat.text = ""//empty other data validator
					myTime.removeEventListener(TimerEvent.TIMER, countTimeDown);//timer stops counting down
					btnChk.removeEventListener(MouseEvent.CLICK,pAnswer)//no other answer can be entered
				}
				if (userPts >= 5)//five points have to be scored in order to progress
				{
					txtEnding.text = "Congratulations! You've completed the game🥳"//congratulatory message
					btnEnd.addEventListener(MouseEvent.CLICK, fl_ClickToGoToAndStopAtFrame_9);//next button is unblocked
					function fl_ClickToGoToAndStopAtFrame_9(event:MouseEvent):void
					{
						suspenseChannel.stop();//stop music once leaving the scene as it collides with other sounds in other level
						clicker.play();//play clicking sound
						myTime.stop();//in case of the timer still working in the background interrumpting the function of other level
						gotoAndStop(40);//scene frame for Congratulations screen
					}
				}
				else if (userPts <= 4)//less than five points counts as a failure of the level
				{
					txtEnding.text = "Unlucky! Try Again😢"//warning message
				}
			}
		}
	}
	else//answer is incorrect
	{
		if (userAns != "")//answer isn't empty
		{
			txtDataValidations.text = ""//empty data validator
		}
		if (userAns <= 999)//answer isn't over three digits
		{
			txtDataValidat.text = ""//empty other data validator
		}
		celebrationChannel.stop();//applause stops if playing
		wrongChannel.stop();//buzzer stops if playing
		wrongChannel = wrong.play();//buzzer plays as answer is incorrect
	}
}