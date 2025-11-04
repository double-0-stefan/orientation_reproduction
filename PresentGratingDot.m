% PresentGratingWithDot.m
% 
% Ramps in a grating, presents it and ramps it out again using a
% sinusoidal temporal ramp.
%
% INPUT
% wPtr              - PTB window pointer
% ifi               - interframe interval
% vblStamp          - last time stamp
% numFrameRamp      - number of frames used for ramp
% presDur           - duration of unmodulated presentations in sec
% gaborTheta        - orientation of Gabor patch
% gaborTex          - unmodulated Gabor texture handle
% gaborTexUp        - matrix of texture handles of ramp up...
% gaborTexDown      - ... and down
% initialWait       - wait until starting with ramp in sec
%
% OUTPUT
% vblStamps         - onset of up ramp, onset of unmodulated presentation, 
%                     onset of down ramp, final time stamp
%
% written by C. Teufel (teufelc@cardiff.ac.uk), 06/16

function [vblStamps] = PresentGratingDot(wPtr, ifi, vblStamp, numFrameRamp, presDur, ...
    gaborTheta, gaborTex, gaborTexUp, gaborTexDown, initialWait, fixColour, xCentre, yCentre)

waitFrames        = floor(presDur/ifi);
initialWaitFrames = floor(initialWait/ifi);

% Ramp in...
for rampLoop = 1:numFrameRamp
    Screen('DrawTexture', wPtr, gaborTexUp(rampLoop, 1), [], [], gaborTheta);
    Screen('DrawDots', wPtr, [xCentre yCentre], 7, fixColour{2}, [], 1);
    vblStamp = Screen('Flip', wPtr, vblStamp + (initialWaitFrames-0.5)*ifi); 
    if rampLoop == 1
        vblStamps.RampUp = vblStamp;
        initialWaitFrames = 0.5;
    end
end

% ... present unmodulated...
Screen('DrawTexture', wPtr, gaborTex, [], [], gaborTheta);
Screen('DrawDots', wPtr, [xCentre yCentre], 7, fixColour{2}, [], 1);
vblStamp            = Screen('Flip', wPtr);%, waitFrames+0.5*ifi);

% ... ramp down.
for rampLoop = 1:numFrameRamp
    Screen('DrawTexture', wPtr, gaborTexDown(rampLoop, 1), [], [], gaborTheta);
    Screen('DrawDots', wPtr, [xCentre yCentre], 7, fixColour{2}, [], 1);
    vblStamps.Final = Screen('Flip', wPtr, vblStamp + (waitFrames-0.5)*ifi);
    if rampLoop == 1
        vblStamps.RampDown = vblStamp;
        waitFrames = 0.5;
    end
end

% Back to normal screen.
Screen('DrawDots', wPtr, [xCentre yCentre], 7, fixColour{1}, [], 1);
vblStamps.Final = Screen('Flip', wPtr);