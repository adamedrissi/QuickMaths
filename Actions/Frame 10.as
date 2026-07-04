import flash.events.Event;//import events in order for them to work
import flash.events.MouseEvent;//events for buttons
import flash.media.SoundChannel;//media for pausing sounds
import flash.media.Sound;//media for playing sounds

var userResponse;//create variable for value according to the user response with numbers and various other buttons

stop();//stops app from moving to another scene automatically

var background:backgroundClass = new backgroundClass();//create variables for background music
var backgroundChannel:SoundChannel = new SoundChannel();//create variable for the music's channel in order for the music to be stopped

backgroundChannel = background.play();//play background music
backgroundChannel.addEventListener(Event.SOUND_COMPLETE,StMusic);
function StMusic(e:Event):void//loop background music 
{
	backgroundChannel = background.play();
	backgroundChannel.addEventListener(Event.SOUND_COMPLETE,StMusic);
}

var clicks:clickClass = new clickClass();//create variable for clicking sound when pressing on any button

btnHome.addEventListener(MouseEvent.CLICK, fl_ClickToGoToAndStopAtFrame_4);//move to Home/Main menu
function fl_ClickToGoToAndStopAtFrame_4(event:MouseEvent):void
{
	backgroundChannel.stop();//stop music once leaving the scene as it collides with other sounds in other scenes
	clicks.play();//play clicking sound
	gotoAndStop(1);//scene frame for Home
}

btnSilent.addEventListener(MouseEvent.CLICK, muteSound);//create mute button
function muteSound(event:MouseEvent):void//function for muting background music
{
	SoundMixer.stopAll();//mute all sounds
}

btn1.addEventListener(MouseEvent.MOUSE_UP,ClickBtn1);//button for number 1
btn2.addEventListener(MouseEvent.MOUSE_UP,ClickBtn2);//button for number 2
btn3.addEventListener(MouseEvent.MOUSE_UP,ClickBtn3);//button for number 3
btn4.addEventListener(MouseEvent.MOUSE_UP,ClickBtn4);//button for number 4
btn5.addEventListener(MouseEvent.MOUSE_UP,ClickBtn5);//button for number 5
btn6.addEventListener(MouseEvent.MOUSE_UP,ClickBtn6);//button for number 6
btn7.addEventListener(MouseEvent.MOUSE_UP,ClickBtn7);//button for number 7
btn8.addEventListener(MouseEvent.MOUSE_UP,ClickBtn8);//button for number 8
btn9.addEventListener(MouseEvent.MOUSE_UP,ClickBtn9);//button for number 9
btn0.addEventListener(MouseEvent.MOUSE_UP,ClickBtn0);//button for number 0

function ClickBtn1(Event:MouseEvent):void//function for button 1
{
	trace(userResponse);//find value on output
	userResponse = 1;
	//append new input to existing text
	txtAnswer.text = (txtAnswer.text + userResponse);
	clicks.play();//play clicking sound when pressing button
}

function ClickBtn2(Event:MouseEvent):void//function for button 2
{
	trace(userResponse);//find value on output
	userResponse = 2;
	//append new input to existing text
	txtAnswer.text = (txtAnswer.text + userResponse);
	clicks.play();//play clicking sound when pressing button
}

function ClickBtn3(Event:MouseEvent):void//function for button 3
{
	trace(userResponse);//find value on output
	userResponse = 3;
	//append new input to existing text
	txtAnswer.text = (txtAnswer.text + userResponse);
	clicks.play();//play clicking sound when pressing button
}

function ClickBtn4(Event:MouseEvent):void//function for button 4
{
	trace(userResponse);//find value on output
	userResponse = 4;
	//append new input to existing text
	txtAnswer.text = (txtAnswer.text + userResponse);
	clicks.play();//play clicking sound when pressing button
}

function ClickBtn5(Event:MouseEvent):void//function for button 5
{
	trace(userResponse);//find value on output
	userResponse = 5;
	//append new input to existing text
	txtAnswer.text = (txtAnswer.text + userResponse);
	clicks.play();//play clicking sound when pressing button
}

function ClickBtn6(Event:MouseEvent):void//function for button 6
{
	trace(userResponse);//find value on output
	userResponse = 6;
	//append new input to existing text
	txtAnswer.text = (txtAnswer.text + userResponse);
	clicks.play();//play clicking sound when pressing button
}

function ClickBtn7(Event:MouseEvent):void//function for button 7
{
	trace(userResponse);//find value on output
	userResponse = 7;
	//append new input to existing text
	txtAnswer.text = (txtAnswer.text + userResponse);
	clicks.play();//play clicking sound when pressing button
}

function ClickBtn8(Event:MouseEvent):void//function for button 8
{
	trace(userResponse);//find value on output
	userResponse = 8;
	//append new input to existing text
	txtAnswer.text = (txtAnswer.text + userResponse);
	clicks.play();//play clicking sound when pressing button
}

function ClickBtn9(Event:MouseEvent):void//function for button 9
{
	trace(userResponse);//find value on output
	userResponse = 9;
	//append new input to existing text
	txtAnswer.text = (txtAnswer.text + userResponse);
	clicks.play();//play clicking sound when pressing button
}

function ClickBtn0(Event:MouseEvent):void//function for button 0
{
	trace(userResponse);//find value on output
	userResponse = 0;
	//append new input to existing text
	txtAnswer.text = (txtAnswer.text + userResponse);
	clicks.play();//play clicking sound when pressing button
}

btnClear.addEventListener(MouseEvent.MOUSE_UP,ClickBtnClear);//button for clearing answer
function ClickBtnClear(Event:MouseEvent):void//function for clear button
{
	userResponse = "";//empty answer box
	// append new input to existing test
	txtAnswer.text= userResponse;
	clicks.play();//play clicking sound when pressing button
}

//Declare variables to store generated numbers
var myRandomNumber1:Number;
var myRandomNumber2:Number;
var genMathOpps:Array = new Array(4);//an array for 5 index
var mathOppSymbol:String;//to store maths operation
var correctAnswer:Number;//correct answer that is compared to user's answer
var QuestionNumber//store count of questions
QuestionNumber = 0//there are no questions before the user starts the level
var gong:gongClass = new gongClass();//create variable for gong sound when finishing the level
var gongChannel:SoundChannel = new SoundChannel();//create variable for gong's channel to stop it from playing
//add action listener for start/play button
btnStart.addEventListener(MouseEvent.CLICK,genQuestions);
//function to generate questions
function genQuestions(Event:MouseEvent):void
{
	
	clicks.play();//play clicking sound
	txtAnswer.text = ""//empty answer
	txtDataValidation.text = ""//empty data validator
	txtDataValid.text = ""//empty other data validator
	//method to generate the two random questions. Maximum number generated is 12
	myRandomNumber1 = 1 + Math.floor(Math.random()*12);//first random number will be generated as a whole number from 1 to 12
	myRandomNumber2 = 1 + Math.floor(Math.random()*12);//second random number will be generated as a whole number from 1 to 12
	//decide which maths operation to perform based on number generated
	for(var countUp:Number = 0;countUp<4;countUp++)//all four maths operations available
	{
		genMathOpps[countUp] = Math.floor(Math.random()*4);//all four maths operations will be generated
		//check value generated
		if(genMathOpps[countUp] == 0)//addition
		{
			mathOppSymbol = "+";
			correctAnswer = myRandomNumber1 + myRandomNumber2;
		}
		else if(genMathOpps[countUp] == 1)//subtraction
		{
			while (myRandomNumber1 < myRandomNumber2)//first random number has to be larger than the second random number to give a positive result
			{
				myRandomNumber1 = 1 + Math.floor(Math.random()*12);
				myRandomNumber2 = 1 + Math.floor(Math.random()*12);
			}
			mathOppSymbol = "-";
			correctAnswer = Math.abs(myRandomNumber1 - myRandomNumber2);//ensures absolute value is received
		}
		else if(genMathOpps[countUp] == 2)//multiplication
		{
			mathOppSymbol = "x";
			correctAnswer = myRandomNumber1 * myRandomNumber2;
		}
		else if(genMathOpps[countUp] == 3)//division
		{
			while (myRandomNumber1 % myRandomNumber2 != 0)//modulus used to generate divisions that give a result with no remainder
			{
				myRandomNumber1 = 1 + Math.floor(Math.random()*12);
				myRandomNumber2 = 1 + Math.floor(Math.random()*12);
			}
			mathOppSymbol = "÷";
			correctAnswer = Math.floor(myRandomNumber1 / myRandomNumber2);//ensures whole value is received
		}
		//addition, subtraction, multiplication and division are above
	}
	//display question
	txtQuestion.text = myRandomNumber1+""+mathOppSymbol+""+myRandomNumber2;//question formula
	txtResult.text = correctAnswer.toString();//display answer
	QuestionNumber = QuestionNumber + 1;//every question has a new number, incrementing the count
	txtQuestionNumber.text = QuestionNumber.toString();//display question and its number
	if (QuestionNumber == 10)//the last question is 10
	{
		btnStart.removeEventListener(MouseEvent.CLICK,genQuestions);//a new question cannot be generated
		btnCheck.removeEventListener(MouseEvent.CLICK,checkAnswer);//the check answer function has to be removed as it works differently in the last question
		btnCheck.addEventListener(MouseEvent.CLICK,cAnswer);//a new check answer function is implemented
		function cAnswer(Event:MouseEvent):void
		{
			clicks.play();//play clicking sound
			userAnswer = Number(txtAnswer.text)//user response is translated to a number value rather than just text to read input
			if (userAnswer > 999)//user answer cannot be over three digits
			{
				txtDataValid.text = "Please enter a smaller number!"//data validation for number size
			}
			if (userAnswer == "")//user answer cannot be empty
			{
				txtDataValidation.text = "Please enter an appropriate answer!"//data validation for null value
			}
			if (correctAnswer == userAnswer)//user answer when entered must coincide with the correct answer to get a point
			{
				userPoints = userPoints + 1;//the score increments by one each time an answer is correct
				txtPoints.text = userPoints.toString();//display score
				trace(userPoints);//find value on output
				cheerChannel.stop();//applause stops if playing
				errorChannel.stop();//buzzer stops if playing
				cheerChannel = cheer.play();//applause plays as answer is correct
				gongChannel = gong.play();//gong plays as level has finished
				txtDataValidation.text = ""//empty data validator
				txtDataValid.text = ""//empty other data validator
				btnCheck.removeEventListener(MouseEvent.CLICK,cAnswer)//no other answer can be entered
			}
			else//user answer does not match with correct answer
			{
				cheerChannel.stop();//applause stops if playing
				errorChannel.stop();//buzzer stops if playing
				errorChannel = error.play();//buzzer plays as answer is incorrect
				gongChannel = gong.play();//gong plays as level has finished
				txtDataValidation.text = ""//empty data validator
				txtDataValid.text = ""//empty other data validator
				btnCheck.removeEventListener(MouseEvent.CLICK,cAnswer)//no other answer can be entered
			}
			if (userPoints >= 5)//five points have to be scored in order to progress 
			{
				txtEnd.text = "Congratulations! You've unlocked Level 1🥳"//congratulatory message
				btnNext.addEventListener(MouseEvent.CLICK, fl_ClickToGoToAndStopAtFrame_5);//next button is unblocked
				function fl_ClickToGoToAndStopAtFrame_5(event:MouseEvent):void
				{
					backgroundChannel.stop();//stop music once leaving the scene as it collides with other sounds in other level
					clicks.play();//play clicking sound
					gotoAndStop(20);//scene frame for Level 1
				}
			}
			else if (userPoints <= 4)//less than five points counts as a failure of the level
			{
				txtEnd.text = "Unlucky! Try Again😢"//warning message
			}
		}
	}
}

btnRestart.addEventListener(MouseEvent.CLICK, restartQuestions)//restart option to retry level from the first question
function restartQuestions(Event:MouseEvent):void//function to allow level to reset upon button input
{
	clicks.play();//play clicking sound
	txtAnswer.text = ""//empty answer
	txtPoints.text = ""//empty and reset score
	txtDataValidation.text = ""//empty data validator
	txtDataValid.text = ""//empty other data validator
	userPoints = 0//score is reset
	txtEnd.text = ""//empty bottom message
	btnStart.addEventListener(MouseEvent.CLICK,genQuestions);//add action listener for start/play button
	btnCheck.addEventListener(MouseEvent.CLICK,checkAnswer);//add action listener for check answer button
	//method to generate the two random questions. Maximum number generated is 12
	myRandomNumber1 = 1 + Math.floor(Math.random()*12);//first random number will be generated as a whole number from 1 to 12
	myRandomNumber2 = 1 + Math.floor(Math.random()*12);//second random number will be generated as a whole number from 1 to 12
	//decide which math operation to perform based on number generated
	for(var countUp:Number = 0;countUp<4;countUp++)//all four maths operations available
	{
		genMathOpps[countUp] = Math.floor(Math.random()*4);//all four maths operations will be generated
		//check value generated
		if(genMathOpps[countUp] == 0)//addition
		{
			mathOppSymbol = "+";
			correctAnswer = myRandomNumber1 + myRandomNumber2;
		}
		else if(genMathOpps[countUp] == 1)//substraction
		{
			while (myRandomNumber1 < myRandomNumber2)//first random number has to be larger than the second random number to give a positive result
			{
				myRandomNumber1 = 1 + Math.floor(Math.random()*12);
				myRandomNumber2 = 1 + Math.floor(Math.random()*12);
			}
			mathOppSymbol = "-";
			correctAnswer = Math.abs(myRandomNumber1 - myRandomNumber2);//ensures absolute value is received
		}
		else if(genMathOpps[countUp] == 2)//multiplication
		{
			mathOppSymbol = "x";
			correctAnswer = myRandomNumber1 * myRandomNumber2;
		}
		else if(genMathOpps[countUp] == 3)//division
		{
			while (myRandomNumber1 % myRandomNumber2 != 0)//modulus used to generate divisions that give a result with no remainder
			{
				myRandomNumber1 = 1 + Math.floor(Math.random()*12);
				myRandomNumber2 = 1 + Math.floor(Math.random()*12);
			}
			mathOppSymbol = "÷";
			correctAnswer = Math.floor(myRandomNumber1 / myRandomNumber2);//ensures whole value is received
		}
		//addition, subtraction, multiplication and division are above
	}
	//display question
	txtQuestion.text = myRandomNumber1+""+mathOppSymbol+""+myRandomNumber2;//question formula
	txtResult.text = correctAnswer.toString();//display answer
	QuestionNumber = 1//goes back to the first question
	txtQuestionNumber.text = QuestionNumber.toString();//display question and its number
}

var userPoints//create variable for score
userPoints = 0//there are no points before the user answers any question

var userAnswer//create variable for user answer in user response

var cheer:cheerClass = new cheerClass();//create variable for the applause sound when getting a correct answer
var cheerChannel:SoundChannel = new SoundChannel();//create variable for the applause's channel to stop it from playing

var error:errorClass = new errorClass();//create variable for the buzzer sound when getting an incorrect answer
var errorChannel:SoundChannel = new SoundChannel();//create variable for the buzzer's channel to stop it from playing

btnCheck.addEventListener(MouseEvent.CLICK,checkAnswer)//user needs to enter answer to check its accuracy
function checkAnswer(Event:MouseEvent):void//function for checking answer
{
	clicks.play();//play clicking sound
	userAnswer = Number(txtAnswer.text)//user response is translated to a number value rather than just text to read input
	if (userAnswer > 999)//answers over three digits are not allowed
	{
		txtDataValid.text = "Please enter a smaller number!"//data validation for number size
	}
	if (userAnswer == "")//user answer cannot be empty
	{
		txtDataValidation.text = "Please enter an appropriate answer!"//data validation for null value
	}
	if (correctAnswer == userAnswer)//compare user answer with correct answer
	{
		userPoints = userPoints + 1;//the score increments by one each time an answer is correct
		txtPoints.text = userPoints.toString();//display score
		trace(userPoints);//find value on output
		
		cheerChannel.stop();//applause stops if playing
		errorChannel.stop();//buzzer stops if playing
		cheerChannel = cheer.play();//applause plays as answer is correct
		
		txtDataValidation.text = ""//empty data validator
		txtDataValid.text = ""//empty other data validator
		txtAnswer.text = ""//empty answer
		
		myRandomNumber1 = 1 + Math.floor(Math.random()*12);//first random number will be generated as a whole number from 1 to 12
		myRandomNumber2 = 1 + Math.floor(Math.random()*12);//second random number will be generated as a whole number from 1 to 12
		for(var countUp:Number = 0;countUp<4;countUp++)//all four maths operations available
		{
			genMathOpps[countUp] = Math.floor(Math.random()*4);//all four maths operations will be generated
			if(genMathOpps[countUp] == 0)//addition
			{
				mathOppSymbol = "+";
				correctAnswer = myRandomNumber1 + myRandomNumber2;
			}
			else if(genMathOpps[countUp] == 1)//subtraction
			{
				while (myRandomNumber1 < myRandomNumber2)//first random number has to be larger than the second random number to give a positive result
				{
					myRandomNumber1 = 1 + Math.floor(Math.random()*12);
					myRandomNumber2 = 1 + Math.floor(Math.random()*12);
				}
				mathOppSymbol = "-";
				correctAnswer = Math.abs(myRandomNumber1 - myRandomNumber2);//ensures absolute value is received
			}
			else if(genMathOpps[countUp] == 2)//multiplication
			{
				mathOppSymbol = "x";
				correctAnswer = myRandomNumber1 * myRandomNumber2;
			}
			else if(genMathOpps[countUp] == 3)//division
			{
				while (myRandomNumber1 % myRandomNumber2 != 0)//modulus used to generate divisions that give a result with no remainder
				{
					myRandomNumber1 = 1 + Math.floor(Math.random()*12);
					myRandomNumber2 = 1 + Math.floor(Math.random()*12);
				}
				mathOppSymbol = "÷";
				correctAnswer = Math.floor(myRandomNumber1 / myRandomNumber2);//ensures whole value is received
			}
		}
		txtQuestion.text = myRandomNumber1+""+mathOppSymbol+""+myRandomNumber2;//question formula
		txtResult.text = correctAnswer.toString();//display answer
		QuestionNumber = QuestionNumber + 1;//every question has a new number, incrementing the count
		txtQuestionNumber.text = QuestionNumber.toString();//display question and its number
		if (QuestionNumber == 10)//the last question is 10
		{
			btnStart.removeEventListener(MouseEvent.CLICK,genQuestions);//a new question can't be generated
			btnCheck.removeEventListener(MouseEvent.CLICK,checkAnswer);//the check answer function has to be removed as it works differently in the last question
			btnCheck.addEventListener(MouseEvent.CLICK,cAnswer);//a new check function is implemented
			function cAnswer(Event:MouseEvent):void
			{
				clicks.play();//play clicking sound
				userAnswer = Number(txtAnswer.text)//user response is translated to a number value rather than just text to read input
				if (userAnswer > 999)//user answer cannot be over three digits
				{
					txtDataValid.text = "Please enter a smaller number!"//data validation for number size
				}
				if (userAnswer == "")//user answer cannot be empty
				{
					txtDataValidation.text = "Please enter an appropriate answer!"//data validation for null value
				}
				if (correctAnswer == userAnswer)//user answer when entered must coincide with the correct answer to get a point
				{
					userPoints = userPoints + 1;//the score increments by one each time an answer is correct
					txtPoints.text = userPoints.toString();//display score
					trace(userPoints);//find value on output
					cheerChannel.stop();//applause stops if playing
					errorChannel.stop();//buzzer stops if playing
					cheerChannel = cheer.play();//applause plays as answer is correct
					gongChannel = gong.play();//gong plays as level has finished
					txtDataValidation.text = ""//empty data validator
					txtDataValid.text = ""//empty other data validator
					btnCheck.removeEventListener(MouseEvent.CLICK,cAnswer)//no other answer can be entered
				}
				else//user answer does not match with correct answer
				{
					cheerChannel.stop();//applause stops if playing
					errorChannel.stop();//buzzer stops if playing
					errorChannel = error.play();//buzzer plays as answer is incorrect
					gongChannel = gong.play();//gong plays as level has finished
					txtDataValidation.text = ""//empty data validator
					txtDataValid.text = ""//empty other data validator
					btnCheck.removeEventListener(MouseEvent.CLICK,cAnswer)//no other answer can be entered
				}
				if (userPoints >= 5)//five points have to be scored in order to progress
				{
					txtEnd.text = "Congratulations! You've unlocked Level 1🥳"//congratulatory message
					btnNext.addEventListener(MouseEvent.CLICK, fl_ClickToGoToAndStopAtFrame_5);//next button is unblocked
					function fl_ClickToGoToAndStopAtFrame_5(event:MouseEvent):void
					{
						backgroundChannel.stop();//stop music once leaving the scene as it collides with other sounds in other level
						clicks.play();//play clicking sound
						gotoAndStop(20);//scene frame for Level 1
					}
				}
				else if (userPoints <= 4)//less than five points counts as a failure of the level
				{
					txtEnd.text = "Unlucky! Try Again😢"//warning message
				}
			}
		}
	}
	else //answer is incorrect
	{
		if (userAnswer != "")//answer isn't empty
		{
			txtDataValidation.text = ""//empty data validator
		}
		if (userAnswer <= 999)//answer isn't over three digits
		{
			txtDataValid.text = ""//empty other data validator
		}
		cheerChannel.stop();//applause stops if playing
		errorChannel.stop();//buzzer stops if playing
		errorChannel = error.play();//buzzer plays as answer is incorrect
	}
}