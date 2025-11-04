% GenerateGaborAndRamp.m
%
% Generates a Gabor patch, the respective sinusoidal ramp, and texture
% handles for all stimuli at the right contrast.
%
% INPUT
%
%
% OUTPUT
%
% written by C. Teufel (teufelc@cardiff.ac.uk), 06/16
% adapted by S Brugger 09/24

function [noiseTex,noiseTexUp,noiseTexDown] = GenerateNoiseAndRamp(wPtr, noise, currContrast, ...
    numFrameRamp, backColour)
 

alphaModulator = currContrast; %ones(size(noise, [1,2]))*currContrast;
backMatrix     = backColour; %ones(size(noise, [1,2]))*backColour;
noise     = noise.*alphaModulator + backMatrix.*(1-alphaModulator);


% Main section
sm = size(noise, 3) - 1*numFrameRamp;
noiseTex = zeros(sm, 1);
for k = 1:sm
    noiseTex(k,1) = Screen('MakeTexture', wPtr, noise(:,:,k), [], 32);
end

% sinusoidal ramps
noiseTexUp = [];
[~, noiseTexUp]   = GenerateRampUpDownNoise(wPtr, noise(:,:,1:numFrameRamp), numFrameRamp, backColour, 1);
[~, noiseTexDown] = GenerateRampUpDownNoise(wPtr, noise(:,:,sm+1:end), numFrameRamp, backColour, 0);