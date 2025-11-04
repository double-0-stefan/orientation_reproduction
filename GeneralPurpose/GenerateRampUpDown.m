% GenerateRampUpDown.m
%
% Ramps a stimulus up or down with a sinusoidal temporal envelope and
% stores the ramped stimulus and the textures in matrices.
%
% INPUT
% wPtr              - PTB window pointer
% imStim            - image stimulus, double scaled to lie between 0 and 1
% numFrameRamp      - number of frames used to show the ramp
% backGround        - background colour, double scaled to lie between 0 and
%                     1
% upDown            - 0 - ramp down, 1 - ramp up
%
% OUTPUT
% imStimMat         - 3d matrix containing all stimuli for the ramp (scaled
%                     to lie between 0 and 255
% imTexMat          - textures of imStimRamp
%
% written by C. Teufel, 06/16

function [imStimMat, imTexMat] = GenerateRampUpDown(wPtr, imStim, numFrameRamp, backGround, upDown)

% Determine step size.
rampStep  = (pi)/(numFrameRamp+1);

% Set up variables.
imStimMat = zeros([size(imStim) numFrameRamp]);
imTexMat  = zeros(numFrameRamp, 1);%2);

% Ramp down.
k = 1;
if upDown==0
    for rampLoop = numFrameRamp:-1:1
        currRamp         = (sin(((rampStep*rampLoop-pi/2)))+1)/2;
        imStimRamp       = imStim.*currRamp + (backGround)*(1-currRamp);
        imStimMat(:,:,k) = imStimRamp;
        imTexMat(k,1)    = Screen('MakeTexture', wPtr, imStimMat(:,:,k));
        k = k+1; 
    end
    
% Ramp up.
elseif upDown==1
    for rampLoop = 1:numFrameRamp
        currRamp         = (sin(((rampStep*rampLoop-pi/2)))+1)/2;
        imStimRamp       = imStim.*currRamp + (backGround)*(1-currRamp);
        imStimMat(:,:,k) = imStimRamp;
        imTexMat(k,1)    = Screen('MakeTexture', wPtr, imStimMat(:,:,k));
        k = k+1;
    end
end
