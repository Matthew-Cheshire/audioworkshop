%% 01 Basic Introduction to Audio Analysis and Using MATLAB

% In this tutorial we're going to look at audio waveforms and then create a 
% very rudimental audio mixer with code 


% HOW TO USE THIS SCRIPT:
%-----------------------
%• Click inside each section (between the %% lines)

%• The blue bar on the left in the Editor Window shows which section is selected

%• Press Ctrl+Enter (or Cmd+Enter on Mac) to RUN that section

%• you'll need to run each part one at a time to get the code to execute

%• as long as you are selected somewhere in the block that section will run

%% 02 lets start by understanding variables

x = 10;

disp(x) %we use the built-in function 'disp' to display things in the Command window

%now press the "cmd" + "enter" key to run this section!! 

%notice how we now have a new variable called "x" in our Workspace 
%we can see the name and the value 

%% 03 A variable doesn't dosen't have to be one value, 
%it can be a whole array of numbers like this:

x = [2 4 5 7 8 9 10 1 3 5];

disp(x) 
%This will now overwrite our previous 'x' variable with this new one. 
%pay attention to the Workspace window when we run this code



%% 04 Let's take a look at this array of numbers
%Here we use the built-in MATLAB 'plot' function to view our varaible

figure (1)
plot(x) % 'plot' is a built in function in MATLAB for plotting data

%just close the plot window onces you've seen it 

%% 05 Negative values! we can also store negative values in our array like this:

x = [0 0.3 0.6 0.8 0.9 1.0 0.9 0.8 0.6 0.3 0 -0.3 -0.6 -0.8 -0.9 -1.0 -0.9 -0.8 -0.6 -0.3];

% we now have 20 values that includes some negative values too. 
%lets inspect this array with a few more built in functions. 

MaximumValue = max(x); %the function 'max' checks the array for the maximum value
disp('the maximum value in x is:'); 
disp(MaximumValue);

MinimumValue = min(x); %the function 'min' checks the array for the minimum value
disp('the minimum value in x is:'); 
disp(MinimumValue);

lengthValue = length(x); %the function 'length' checks the length of the variable
disp('the length of x is:')
disp(lengthValue);



%% 06 Now lets plot "x" again to take a look at it:

figure(1)
%write code here:



%You should see something that looks like an sinewave 


%% 07 Now lets read in an actual audio sample to see what that looks like!!

%we're going to use the MATLAB function called 'audioread' to read in audio
%like this:

Vocals = audioread('Vocals.aif'); 

% We've called it "Vocals" to better keep track of what this variable is, 
% but we can call it anything we want %for example "Vox1", "Lead_Vox",
% but we can't name a function starting with a numer 
% like "1vox" or have a space in the like "lead vocal" this will give you an error message 
 

%Go ahead and try naming the variable with either a number at the start or
%with a space in the name to see what errors we get in the Command Window


%make sure you set the variable name back to "Vocals" afterwards
%double check the Workspace to see what all your variables are called

%% 08 Lets plot out the "Vocals" variable to see what an actual audio file looks like

figure (2)

%write code here:




%what do you notice about the plot? 
%we have time on the x axis and amplitude on the y axis
%in the plot window click "tools" and "Zoom in" to inspect parts of the waveform


%% 09 Now lets change the amplitude of the signal

%If we want to change the amplitude of the signal we can use 
% multiplication to scale the whole signal smaller or bigger

VocalsScaled = Vocals * 0.5;

%here we're making a new variable thats been multipled (*) by 0.5
%we don't use "X" for mulitplication as MATLAB treats this like a letter
%values less than 1 will make the signal smaller 

figure (3)
plot(VocalsScaled)

%Now try making the signal louder, play around with a few different values 
%pay attention to the Y axis of the plot to see what changes you're making



%% 10 Plotting two things at once !!

%lets look at the original Vocal with the scaled version
%for this we'll use 'subplots'

figure (4)

subplot(2,1,1) %this creates a 2x1 subplot, and the 1st plot
plot(Vocals)
title ('Original Sample')

subplot(2,1,2) %this creates a 2x1 subplot, and the 2nd plot
plot(VocalsScaled)
title ('Scaled Sample')

%we can now scale entire samples to affect their amplitude
%again look at the y axis to see the new amplitude of the scaled signal

%% 11 Now lets see what the 'Guitar.aif' looks like

%use the function 'audioread()' to read in Guitar.aif, look at part 07 for help

%write code here:

Guitar = ??? ; 

figure (5)
plot(Guitar)


%% 12 Lets add or "Mix" these two signal together now!

ourMix = Vocals + Guitar; % we can just use "+" to add them


figure (6)

subplot(3,1,1) %this creates a 3x1 subplot, and the 1st plot
plot(Vocals)
title ('Vocals')

subplot(3,1,2) %this creates a 3x1 subplot, and the 2nd plot
plot(Guitar)
title ('Guitar')

subplot(3,1,3) %this creates a 3x1 subplot, and the 3rd plot
plot(ourMix)
title ('ourMix')


%% 13 Now lets write some code to scale the Guitar signal too

VocalsScaled = Vocals * 1.2;
GuitarScaled = ??? ; 

%play around with the scale of the two signals and view them
ourMix = VocalsScaled + GuitarScaled;

figure (7)
plot(ourMix);



%% 14 Lets read in the last 2 recording from our multi-track recording session
%again use audioread(); to read in these two signal
%look back at how we did it in part 07 if you're stuck

Bass = ??? ;
Drums = ??? ; 


%check the Workspace to make sure the variables are created

%% 15 Let take a look at all 4 of our signals. 
%use 'subplot' like in part 10 and part 12 to look at all four signals.


figure (8)

subplot(4,1,1) %this creates a 4x1 subplot, and the 1st plot
plot(Vocals)
title ('Vocals')

%add code for the other 3 instruments subplots here:











%% 16 Lets write some code to change the amplitude of all 4 tracks sepearately
% use part 09 to help you if you get stuck

VocalsScaled = ??? ; 
GuitarScaled = ??? ;
BassScaled = ??? ; 
DrumsScaled = ??? ; 

ourMix = VocalsScaled + GuitarScaled + BassScaled + DrumsScaled;


figure (9)
plot(ourMix); %plot the final mix 



%% 17 Lets "Normalise" the mix
%normalising in this context means making the loudest value to be +1. 
%with all the signals added togehter it might be louded than +1, this can cause clipping

%first lets find the maximum value of the absolute of "ourMix"
%absoluate just means there are no negative values they all get flipped to possitive values 

MixMax = max(abs(ourMix)); %Here we check 'max' of the 'abs' (absolute) values from "ourMix"

disp('the maximum value of the absolute signal is:')
disp (MixMax)

%check the Command window to see the value


%% 18 now we have the "MixMax" value we'll divide the whole mix by this value

NormalisedMix = ourMix / MixMax; %here the "/" is a divide

figure (10)
plot(NormalisedMix);

NewMax = max(abs(NormalisedMix)); %checking the New Maximum value
disp('the new maximum value of the signal is:')
disp (NewMax)

%% 19 Now go back to part 16 and change the mix drastically, 
% try making one instrument too loud to observe how that changes the plot
% then make all the tracks really quiet and obverse how normalising can fix this

%%

%If you want to listen to your Mix you can use the built-in 'sound' function 
%like this

sound(ourMix,44100)

%the number 44100 tells 'sound' what sample reate to play the variable

%% 20 Now we can: 
    % make and name variables
    % read in audio files using 'audioread'
    % check the sample's length
    % check its min and max values
    % plot the signal (and give it the plot a title)
    % use subplots to plot mulitple things at once. 
    % scale the signal with "*" to make the amplitude bigger or smaller
    % mix signals together using "+"
    % normalise samples by checking the max of the absolute then using "/"

% these simple steps form the basis of much more advance audio analysis 
% but are important first steps in handeling and processing all kinds of audio data
