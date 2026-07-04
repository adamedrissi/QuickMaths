import flash.events.Event;//import events in order for them to work
import flash.events.MouseEvent;//events for buttons
import flash.media.SoundChannel;//media for pausing sounds
import flash.media.Sound;//media for playing sounds
import flash.utils.Timer;//utils package for countdown timer

var userRes;//create variable for user response with numbers

stop();//stops app from moving to another scene automatically

var think:thinkClass = new thinkClass();//create variables for background music
var thinkChannel:SoundChannel = new SoundChannel();//create variable for the music's channel in order for the music to be stopped

thinkChannel = think.play();//play background music
thinkChannel.addEventListener(Event.SOUND_COMPLETE,RestartMusic);
function RestartMusic(e:Event):void//loop background music 
{
	thinkChannel = think.play();
	thinkChannel.addEventListener(Event.SOUND_COMPLETE,RestartMusic);
}

var clicking:clickClass = new clickClass();//create variable for clicking sound when pressing on any button

btnHome1.addEventListener(MouseEvent.CLICK, fl_ClickToGoToAndStopAtFrame_6);//move to Home/Main menu
function fl_ClickToGoToAndStopAtFrame_6(event:MouseEvent):void
{
	thinkChannel.stop();//stop music once leaving the scene as it collides with other sounds in other scenes
	clicking.play();//play clicking sound
	myTimer.stop();//stop timer once leaving the scene to avoid errors or interrumptions as other scenes do not include this feature
	gotoAndStop(1);//scene frame for Home
}

btnSilence.addEventListener(MouseEvent.CLICK, muteMusic);//create mute button
function muteMusic(event:MouseEvent):void//function for muting background music
{
	SoundMixer.stopAll();//mute all sounds
}

btnOne.addEventListener(MouseEvent.MOUSE_UP,ClickBtnOne);//button for number 1
btnTwo.addEventListener(MouseEvent.MOUSE_UP,ClickBtnTwo);//button for number 2
btnThree.addEventListener(MouseEvent.MOUSE_UP,ClickBtnThree);//button for number 3
btnFour.addEventListener(MouseEvent.MOUSE_UP,ClickBtnFour);//button for number 4
btnFive.addEventListener(MouseEvent.MOUSE_UP,ClickBtnFive);//button for number 5
btnSix.addEventListener(MouseEvent.MOUSE_UP,ClickBtnSix);//button for number 6
btnSeven.addEventListener(MouseEvent.MOUSE_UP,ClickBtnSeven);//button for number 7
btnEight.addEventListener(MouseEvent.MOUSE_UP,ClickBtnEight);//button for number 8
btnNine.addEventListener(MouseEvent.MOUSE_UP,ClickBtnNine);//button for number 9
btnZero.addEventListener(MouseEvent.MOUSE_UP,ClickBtnZero);//button for number 0

function ClickBtnOne(Event:MouseEvent):void//function for button 1
{
	trace(userRes);//find value on output
	userRes = 1;
	//append new input to existing text
	txtAns.text = (txtAns.text + userRes);
	clicking.play();//play clicking sound when pressing button
}

function ClickBtnTwo(Event:MouseEvent):void//function for button 2
{
	trace(userRes);//find value on output
	userRes = 2;
	//append new input to existing text
	txtAns.text = (txtAns.text + userRes);
	clicking.play();//play clicking sound when pressing button
}

function ClickBtnThree(Event:MouseEvent):void//function for button 3
{
	trace(userRes);//find value on output
	userRes = 3;
	//append new input to existing text
	txtAns.text = (txtAns.text + userRes);
	clicking.play();//play clicking sound when pressing button
}

function ClickBtnFour(Event:MouseEvent):void//function for button 4
{
	trace(userRes);//find value on output
	userRes = 4;
	//append new input to existing text
	txtAns.text = (txtAns.text + userRes);
	clicking.play();//play clicking sound when pressing button
}

function ClickBtnFive(Event:MouseEvent):void//function for button 5
{
	trace(userRes);//find value on output
	userRes = 5;
	//append new input to existing text
	txtAns.text = (txtAns.text + userRes);
	clicking.play();//play clicking sound when pressing button
}

function ClickBtnSix(Event:MouseEvent):void//function for button 6
{
	trace(userRes);//find value on output
	userRes = 6;
	//append new input to existing text
	txtAns.text = (txtAns.text + userRes);
	clicking.play();//play clicking sound when pressing button
}

function ClickBtnSeven(Event:MouseEvent):void//function for button 7
{
	trace(userRes);//find value on output
	userRes = 7;
	//append new input to existing text
	txtAns.text = (txtAns.text + userRes);
	clicking.play();//play clicking sound when pressing button
}

function ClickBtnEight(Event:MouseEvent):void//function for button 8
{
	trace(userRes);//find value on output
	userRes = 8;
	//append new input to existing text
	txtAns.text = (txtAns.text + userRes);
	clicking.play();//play clicking sound when pressing button
}

function ClickBtnNine(Event:MouseEvent):void//function for button 9
{
	trace(userRes);//find value on output
	userRes = 9;
	//append new input to existing text
	txtAns.text = (txtAns.text + userRes);
	clicking.play();//play clicking sound when pressing button
}

function ClickBtnZero(Event:MouseEvent):void//function for button 0
{
	trace(userRes);//find value on output
	userRes = 0;
	//append new input to existing text
	txtAns.text = (txtAns.text + userRes);
	clicking.play();//play clicking sound when pressing button
}

btnC.addEventListener(MouseEvent.MOUSE_UP,ClickBtnC);//button for clearing answer
function ClickBtnC(Event:MouseEvent):void//function for clear button
{
	userRes = "";//empty answer box
	// append new input to existing test
	txtAns.text= userRes;
	clicking.play();//play clicking sound when pressing button
}

//Declare variables to store generated numbers
var myRandomNum1:Number;
var myRandomNum2:Number;
var genMathsOpps:Array = new Array(4);//an array for 5 index
var mathsOppSymbol:String;//To store maths operation
var correctResult:Number;//correct answer that is compared to user's answer
var QuesNum//store count of questions
QuesNum = 0//there are no questions before the user starts the level

var gongs:gongClass = new gongClass();//create variable for gong sound when finishing the level
var gongsChannel:SoundChannel = new SoundChannel();//create variable for gong's channel to stop it from playing

var countDown:Number = 20;//set countdown to 20 seconds
var myTimer:Timer = new Timer(1000, countDown);//set timer for 1000 intervals
txtMyTime.text = countDown.toString();//timer is set on/to text

myTimer.addEventListener(TimerEvent.TIMER, countTimeDown);
function countTimeDown(Event:TimerEvent):void//function for timer
{
	countDown--;//timer counts down
    txtMyTime.text = countDown.toString();
	if(countDown == 0)//when timer ends
	{
		countDown = 20;//timer is set to counting down from 20 again
		myTimer.reset();//timer clears and resets
		myTimer.start();//timer starts again
		
		txtDataValidator.text = ""//empty data validator
		txtDataValida.text = ""//empty other data validator
		txtAns.text = ""//empty answer
		//method to generate the two random questions. Maximum number generated is 12
		myRandomNum1 = 1 + Math.floor(Math.random()*12);//first random number will be generated as a whole number from 1 to 12
		myRandomNum2 = 1 + Math.floor(Math.random()*12);//second random number will be generated as a whole number from 1 to 12
		myTimer.start();//timer starts once question is generated
		for(var countUp:Number = 0;countUp<4;countUp++)//all four maths operations available
		{
			genMathsOpps[countUp] = Math.floor(Math.random()*4);//all four maths operations will be generated
			if(genMathsOpps[countUp] == 0)//addition
			{
				mathsOppSymbol = "+";
				correctResult = myRandomNum1 + myRandomNum2;
			}
			else if(genMathsOpps[countUp] == 1)//subtraction
			{
				while (myRandomNum1 < myRandomNum2)//first random number has to be larger than the second random number to give a positive result
				{
					myRandomNum1 = 1 + Math.floor(Math.random()*12);
					myRandomNum2 = 1 + Math.floor(Math.random()*12);
				}
				mathsOppSymbol = "-";
				correctResult = Math.abs(myRandomNum1 - myRandomNum2);//ensures absolute value is received
			}
			else if(genMathsOpps[countUp] == 2)//multiplication
			{
				mathsOppSymbol = "x";
				correctResult = myRandomNum1 * myRandomNum2;
			}
			else if(genMathsOpps[countUp] == 3)//division
			{
				while (myRandomNum1 % myRandomNum2 != 0)//modulus used to generate divisions that give a result with no remainder
				{
					myRandomNum1 = 1 + Math.floor(Math.random()*12);
					myRandomNum2 = 1 + Math.floor(Math.random()*12);
				}
				mathsOppSymbol = "÷";
				correctResult = Math.floor(myRandomNum1 / myRandomNum2);//ensures whole value is received
			}//addition, subtraction, multiplication and division are above
		}
		txtQuery.text = myRandomNum1+""+mathsOppSymbol+""+myRandomNum2;//question formula
		txtCorrect.text = correctResult.toString();//display answer
		QuesNum = QuesNum + 1;//every question has a new number, incrementing the count
		txtQuesNum.text = QuesNum.toString();//display question and its number
		if (QuesNum == 10)//the last question is 10
		{
			btnCommence.removeEventListener(MouseEvent.CLICK,genQueries);//a new question can't be generated
			btnProve.removeEventListener(MouseEvent.CLICK,proveAnswer);//the check answer function has to be removed as it works differently in the last question
			btnProve.addEventListener(MouseEvent.CLICK,pAnswer);//a new check function is implemented
			function pAnswer(Event:MouseEvent):void
			{
				clicking.play();//play clicking sound
				userResult = Number(txtAns.text)//user response is translated to a number value rather than just text to read input
				if (userResult > 999)//user answer cannot be over three digits
				{
					txtDataValida.text = "Please enter a smaller number!"//data validation for number size
				}
				if (userResult == "")//user answer cannot be empty
				{
					txtDataValidator.text = "Please enter an appropriate answer!"//data validation for null value
				}
				if (correctResult == userResult)//user answer when entered must coincide with the correct answer to get a point
				{
					userScore = userScore + 1;//the score increments by one each time an answer is correct
					txtScore.text = userScore.toString();//display score
					trace(userScore);//find value on output
					cheersChannel.stop();//applause stops if playing
					incorrectChannel.stop();//buzzer stops if playing
					cheersChannel = cheers.play();//applause plays as answer is correct
					gongsChannel = gongs.play();//gong plays as level has finished
					txtDataValidator.text = ""//empty data validator
					txtDataValida.text = ""//empty other data validator
					myTimer.removeEventListener(TimerEvent.TIMER, countTimeDown);//timer is paused and never resumed unless level is restarted
					btnProve.removeEventListener(MouseEvent.CLICK,pAnswer)//no other answer can be entered
				}
				else//user answer does not match with correct answer
				{
					cheersChannel.stop();//applause stops if playing
					incorrectChannel.stop();//buzzer stops if playing
					incorrectChannel = incorrect.play();//buzzer plays as answer is incorrect
					gongsChannel = gongs.play();//gong plays as level has finished
					txtDataValidator.text = ""//empty data validator
					txtDataValida.text = ""//empty other data validator
					myTimer.removeEventListener(TimerEvent.TIMER, countTimeDown);//timer is paused and never resumed unless level is restarted
					btnProve.removeEventListener(MouseEvent.CLICK,pAnswer)//no other answer can be entered
				}
				if (userScore >= 5)//five points have to be scored in order to progress
				{
					txtE.text = "Congratulations! You've unlocked Level 2🥳"//congratulatory message
					btnN.addEventListener(MouseEvent.CLICK, fl_ClickToGoToAndStopAtFrame_7);//next button is unblocked
					function fl_ClickToGoToAndStopAtFrame_7(event:MouseEvent):void
					{
						thinkChannel.stop();//stop music once leaving the scene as it collides with other sounds in other level
						clicking.play();//play clicking sound
						myTimer.stop();//in case of the timer still working in the background interrumpting the function of other level
						gotoAndStop(30);//scene frame for Level 2
					}
				}
				else if (userScore <= 4)//less than five points counts as a failure of the level
				{
					txtE.text = "Unlucky! Try Again😢"//warning message
				}
			}
		}
	}
}
//add action listener for your start/play button
btnCommence.addEventListener(MouseEvent.CLICK,genQueries);
//function to generate questions
function genQueries(Event:MouseEvent):void
{
	clicking.play();//play clicking sound
	countDown = 20;//timer is set to counting down from 20 again
	myTimer.reset();//timer clears and resets
	myTimer.start();//timer starts again
	txtAns.text = ""//empty answer
	txtDataValidator.text = ""//empty data validator
	txtDataValida.text = ""//empty other data validator
	//method to generate the two random questions. Maximum number generated is 12
	myRandomNum1 = 1 + Math.floor(Math.random()*12);//first random number will be generated as a whole number from 1 to 12
	myRandomNum2 = 1 + Math.floor(Math.random()*12);//second random number will be generated as a whole number from 1 to 12
	myTimer.start();//timer starts again
	//decide which maths operation to perform based on number generated
	for(var countUp:Number = 0;countUp<4;countUp++)//all four maths operations available
	{
		genMathsOpps[countUp] = Math.floor(Math.random()*4);//all four maths operations will be generated
		//check value generated
		if(genMathsOpps[countUp] == 0)//addition
		{
			mathsOppSymbol = "+";
			correctResult = myRandomNum1 + myRandomNum2;
		}
		else if(genMathsOpps[countUp] == 1)//subtraction
		{
			while (myRandomNum1 < myRandomNum2)//first random number has to be larger than the second random number to give a positive result
			{
				myRandomNum1 = 1 + Math.floor(Math.random()*12);
				myRandomNum2 = 1 + Math.floor(Math.random()*12);
			}
			mathsOppSymbol = "-";
			correctResult = Math.abs(myRandomNum1 - myRandomNum2);//ensures absolute value is received
		}
		else if(genMathsOpps[countUp] == 2)//multiplication
		{
			mathsOppSymbol = "x";
			correctResult = myRandomNum1 * myRandomNum2;
		}
		else if(genMathsOpps[countUp] == 3)//division
		{
			while (myRandomNum1 % myRandomNum2 != 0)//modulus used to generate divisions that give a result with no remainder
			{
				myRandomNum1 = 1 + Math.floor(Math.random()*12);
				myRandomNum2 = 1 + Math.floor(Math.random()*12);
			}
			mathsOppSymbol = "÷";
			correctResult = Math.floor(myRandomNum1 / myRandomNum2);//ensures whole value is received
		}
		//addition, subtraction, multiplication and division are above
	}
//display question
txtQuery.text = myRandomNum1+""+mathsOppSymbol+""+myRandomNum2;//question formula
txtCorrect.text = correctResult.toString();//display answer
QuesNum = QuesNum + 1;//every question has a new number, incrementing the count
txtQuesNum.text = QuesNum.toString();//display question and its number
if (QuesNum == 10)//the last question is 10
{
	btnCommence.removeEventListener(MouseEvent.CLICK,genQueries);//a new question cannot be generated
	btnProve.removeEventListener(MouseEvent.CLICK,proveAnswer);//the check answer function has to be removed as it works differently in the last question
	btnProve.addEventListener(MouseEvent.CLICK,pAnswer);//a new check answer function is implemented
	function pAnswer(Event:MouseEvent):void
	{
		clicking.play();//play clicking sound
		userResult = Number(txtAns.text)//user response is translated to a number value rather than just text to read input
		if (userResult > 999)//user answer cannot be over three digits
		{
			txtDataValida.text = "Please enter a smaller number!"//data validation for number size
		}
		if (userResult == "")//user answer cannot be empty
		{
			txtDataValidator.text = "Please enter an appropriate answer!"//data validation for null value
		}
		if (correctResult == userResult)//user answer when entered must coincide with the correct answer to get a point
		{
			userScore = userScore + 1;//the score increments by one each time an answer is correct
			txtScore.text = userScore.toString();//display score
			trace(userScore);//find value on output
			cheersChannel.stop();//applause stops if playing
			incorrectChannel.stop();//buzzer stops if playing
			cheersChannel = cheers.play();//applause plays as answer is correct
			gongsChannel = gongs.play();//gong plays as level has finished
			txtDataValidator.text = ""//empty data validator
			txtDataValida.text = ""//empty other data validator
			myTimer.removeEventListener(TimerEvent.TIMER, countTimeDown);//timer is paused and never resumed unless level is restarted
			btnProve.removeEventListener(MouseEvent.CLICK,pAnswer)//no other answer can be entered
		}
		else //user answer does not match with correct answer
		{
			cheersChannel.stop();//applause stops if playing
			incorrectChannel.stop();//buzzer stops if playing
			incorrectChannel = incorrect.play();//buzzer plays as answer is incorrect
			gongsChannel = gongs.play();//gong plays as level has finished
			txtDataValidator.text = ""//empty data validator
			txtDataValida.text = ""//empty other data validator
			myTimer.removeEventListener(TimerEvent.TIMER, countTimeDown);//timer is paused and never resumed unless level is restarted
			btnProve.removeEventListener(MouseEvent.CLICK,pAnswer)//no other answer can be entered
		}
		if (userScore >= 5)//five points have to be scored in order to progress
		{
			txtE.text = "Congratulations! You've unlocked Level 2🥳"//congratulatory message
			btnN.addEventListener(MouseEvent.CLICK, fl_ClickToGoToAndStopAtFrame_7);//next button is unblocked
			function fl_ClickToGoToAndStopAtFrame_7(event:MouseEvent):void
			{
				thinkChannel.stop();//stop music once leaving the scene as it collides with other sounds in other level
				clicking.play();//play clicking sound
				myTimer.stop();//in case of the timer still working in the background interrumpting the function of other level
				gotoAndStop(30);//scene frame for Level 2
			}
		}
		else if (userScore <= 4)//less than five points counts as a failure of the level
		{
			txtE.text = "Unlucky! Try Again😢"//warning message
		}
	}
}
}

btnRepeat.addEventListener(MouseEvent.CLICK, repeatQuestions)//restart option to retry level from the first question
function repeatQuestions(Event:MouseEvent):void//function to allow level to reset upon button input
{
	clicking.play();//play clicking sound
	countDown = 20;//timer is set to counting down from 20 again
	myTimer.reset();//timer clears and resets
	myTimer.start();//timer starts again
	txtAns.text = ""//empty answer
	txtDataValidator.text = ""//empty data validator
	txtDataValida.text = ""//empty other data validator
	txtScore.text = ""//empty and reset score
	userScore = 0//score is reset
	txtE.text = ""//empty bottom message
	btnCommence.addEventListener(MouseEvent.CLICK,genQueries);//add action listener for start/play button
	btnProve.addEventListener(MouseEvent.CLICK,proveAnswer);//add action listener for check answer button
	myTimer.addEventListener(TimerEvent.TIMER, countTimeDown);//add action listener for countdown timer
	//method to generate the two random questions. Maximum number generated is 12
	myRandomNum1 = 1 + Math.floor(Math.random()*12);//first random number will be generated as a whole number from 1 to 12
	myRandomNum2 = 1 + Math.floor(Math.random()*12);//second random number will be generated as a whole number from 1 to 12
	myTimer.start();//start countdown timer
	//decide which math operation to perform based on number generated
	for(var countUp:Number = 0;countUp<4;countUp++)//all four maths operations available
	{
		genMathsOpps[countUp] = Math.floor(Math.random()*4);//all four maths operations will be generated
		//check value generated
		if(genMathsOpps[countUp] == 0)//addition
		{
			mathsOppSymbol = "+";
			correctResult = myRandomNum1 + myRandomNum2;
		}
		else if(genMathsOpps[countUp] == 1)//substraction
		{
			while (myRandomNum1 < myRandomNum2)//first random number has to be larger than the second random number to give a positive result
			{
				myRandomNum1 = 1 + Math.floor(Math.random()*12);
				myRandomNum2 = 1 + Math.floor(Math.random()*12);
			}
			mathsOppSymbol = "-";
			correctResult = Math.abs(myRandomNum1 - myRandomNum2);//ensures absolute value is received
		}
		else if(genMathsOpps[countUp] == 2)//multiplication
		{
			mathsOppSymbol = "x";
			correctResult = myRandomNum1 * myRandomNum2;
		}
		else if(genMathsOpps[countUp] == 3)//division
		{
			while (myRandomNum1 % myRandomNum2 != 0)//modulus used to generate divisions that give a result with no remainder
			{
				myRandomNum1 = 1 + Math.floor(Math.random()*12);
				myRandomNum2 = 1 + Math.floor(Math.random()*12);
			}
			mathsOppSymbol = "÷";
			correctResult = Math.floor(myRandomNum1 / myRandomNum2);//ensures whole value is received
		}
		//addition, subtraction, multiplication and division are above
	}
	txtQuery.text = myRandomNum1+""+mathsOppSymbol+""+myRandomNum2;//question formula
	txtCorrect.text = correctResult.toString();//display answer
	QuesNum = 1;//goes back to the first question
	txtQuesNum.text = QuesNum.toString();//display question and its number
}

var userScore//create variable for score
userScore = 0//there are no points before the user answers any question

var userResult//create variable for user answer in user response

var cheers:cheerClass = new cheerClass();//create variable for the applause sound when getting a correct answer
var cheersChannel:SoundChannel = new SoundChannel();//create variable for the applause's channel to stop it from playing

var incorrect:errorClass = new errorClass();//create variable for the buzzer sound when getting an incorrect answer
var incorrectChannel:SoundChannel = new SoundChannel();//create variable for the buzzer's channel to stop it from playing

btnProve.addEventListener(MouseEvent.CLICK,proveAnswer)//user needs to enter answer to check its accuracy
function proveAnswer(Event:MouseEvent):void//function for checking answer
{
	clicking.play();//play clicking sound
	userResult = Number(txtAns.text)//read input
	if (userResult > 999)//answers over three digits are not allowed
	{
		txtDataValida.text = "Please enter a smaller number!"//data validation for number size
	}
	if (userResult == "")//user answer cannot be empty
	{
		txtDataValidator.text = "Please enter an appropriate answer!"//data validation for null value
	}
	if (correctResult == userResult)//compare user answer with correct answer
	{
		userScore = userScore+ 1;//the score increments by one each time an answer is correct
		txtScore.text = userScore.toString();//display score
		trace(userScore);//find value on output
		
		cheersChannel.stop();//applause stops if playing
		incorrectChannel.stop();//buzzer stops if playing
		cheersChannel = cheers.play();//applause plays as answer is correct
		
		countDown = 20;//timer is set to counting down from 20
		myTimer.reset();//timer clears and resets
		myTimer.start();//countdown timer starts
		
		txtAns.text = ""//empty answer
		txtDataValidator.text = ""//empty data validator
		txtDataValida.text = ""//empty other data validator
		
		myRandomNum1 = 1 + Math.floor(Math.random()*12);//first random number will be generated as a whole number from 1 to 12
		myRandomNum2 = 1 + Math.floor(Math.random()*12);//second random number will be generated as a whole number from 1 to 12
		for(var countUp:Number = 0;countUp<4;countUp++)//all four maths operations available
		{
			genMathsOpps[countUp] = Math.floor(Math.random()*4);//all four maths operations will be generated
			if(genMathsOpps[countUp] == 0)//addition
			{
				mathsOppSymbol = "+";
				correctResult = myRandomNum1 + myRandomNum2;
			}
			else if(genMathsOpps[countUp] == 1)//substraction
			{
				while (myRandomNum1 < myRandomNum2)//first random number has to be larger than the second random number to give a positive result
				{
					myRandomNum1 = 1 + Math.floor(Math.random()*12);
					myRandomNum2 = 1 + Math.floor(Math.random()*12);
				}
				mathsOppSymbol = "-";
				correctResult = Math.abs(myRandomNum1 - myRandomNum2);//ensures absolute value is received
			}
			else if(genMathsOpps[countUp] == 2)//multiplication
			{
				mathsOppSymbol = "x";
				correctResult = myRandomNum1 * myRandomNum2;
			}
			else if(genMathsOpps[countUp] == 3)//division
			{
				while (myRandomNum1 % myRandomNum2 != 0)//modulus used to generate divisions that give a result with no remainder
				{
					myRandomNum1 = 1 + Math.floor(Math.random()*12);
					myRandomNum2 = 1 + Math.floor(Math.random()*12);
				}
				mathsOppSymbol = "÷";
				correctResult = Math.floor(myRandomNum1 / myRandomNum2);//ensures whole value is received
			}
		}//display question
		txtQuery.text = myRandomNum1+""+mathsOppSymbol+""+myRandomNum2;//question formula
		txtCorrect.text = correctResult.toString();//display answer
		QuesNum = QuesNum + 1;//every question has a new number, incrementing the count
		txtQuesNum.text = QuesNum.toString();//display question and its number
		if (QuesNum == 10)//the last question is 10
		{
			btnCommence.removeEventListener(MouseEvent.CLICK,genQueries);//a new question cannot be generated
			btnProve.removeEventListener(MouseEvent.CLICK,proveAnswer);//the check answer function has to be removed as it works differently in the last question
			btnProve.addEventListener(MouseEvent.CLICK,pAnswer);//a new check answer function is implemented
			function pAnswer(Event:MouseEvent):void
			{
				clicking.play();//play clicking sound
				userResult = Number(txtAns.text)//user response is translated to a number value rather than just text to read input
				if (userResult > 999)//user answer cannot be over three digits
				{
					txtDataValida.text = "Please enter a smaller number!"//data validation for number size
				}
				if (userResult == "")//user answer cannot be empty
				{
					txtDataValidator.text = "Please enter an appropriate answer!"//data validation for null value
				}
				if (correctResult == userResult)//user answer when entered must coincide with the correct answer to get a point
				{
					userScore = userScore + 1;//the score increments by one each time an answer is correct
					txtScore.text = userScore.toString();//display score
					trace(userScore);//find value on output
					cheersChannel.stop();//applause stops if playing
					incorrectChannel.stop();//buzzer stops if playing
					cheersChannel = cheers.play();//applause plays as answer is correct
					gongsChannel = gongs.play();//gong plays as level has finished
					txtDataValidator.text = ""//empty data validator
					txtDataValida.text = ""//empty other data validator
					myTimer.removeEventListener(TimerEvent.TIMER, countTimeDown);//timer stops counting down
					btnProve.removeEventListener(MouseEvent.CLICK,pAnswer)//no other answer can be entered
				}
				else//user answer does not match with correct answer
				{
					cheersChannel.stop();//applause stops if playing
					incorrectChannel.stop();//buzzer stops if playing
					incorrectChannel = incorrect.play();//buzzer plays as answer is incorrect
					gongsChannel = gongs.play();//gong plays as level has finished
					txtDataValidator.text = ""//empty data validator
					txtDataValida.text = ""//empty other data validator
					myTimer.removeEventListener(TimerEvent.TIMER, countTimeDown);//timer stops counting down
					btnProve.removeEventListener(MouseEvent.CLICK,pAnswer)//no other answer can be entered
				}
				if (userScore >= 5)//five points have to be scored in order to progress
				{
					txtE.text = "Congratulations! You've unlocked Level 2🥳"//congratulatory message
					btnN.addEventListener(MouseEvent.CLICK, fl_ClickToGoToAndStopAtFrame_7);//next button is unblocked
					function fl_ClickToGoToAndStopAtFrame_7(event:MouseEvent):void
					{
						thinkChannel.stop();//stop music once leaving the scene as it collides with other sounds in other level
						clicking.play();//play clicking sound
						myTimer.stop();//in case of the timer still working in the background interrumpting the function of other level
						gotoAndStop(30);//scene frame for Level 2
					}
				}
				else if (userScore <= 4)//less than five points counts as a failure of the level
				{
					txtE.text = "Unlucky! Try Again😢"//warning message
				}
			}
		}
	}
	else //answer is incorrect
	{
		if (userResult != "")//answer isn't empty
		{
			txtDataValidator.text = ""//empty data validator
		}
		if (userResult <= 999)//answer isn't over three digits
		{
			txtDataValida.text = ""//empty other data validator
		}
		cheersChannel.stop();//applause stops if playing
		incorrectChannel.stop();//buzzer stops if playing
		incorrectChannel = incorrect.play();//buzzer plays as answer is incorrect
	}
}