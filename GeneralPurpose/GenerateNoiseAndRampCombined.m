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

function [noiseTex,noiseTexUp,noiseTexDown] = GenerateNoiseAndRampCombined(wPtr, noise, ...
    noiseContrast, grating1, grating1Contrast, grating1Frames, grating2, grating2Contrast, grating2Frames, numFrameRamp, backColour)
 
noise = noise.*noiseContrast + backColour.*(1-noiseContrast);
grating1 = grating1.*grating1Contrast + backColour.*(1-grating1Contrast);
grating2 = grating2.*grating2Contrast + backColour.*(1-grating2Contrast);


% Main section
sm = size(noise, 3) - 2*numFrameRamp;
noiseTex = zeros(sm, 1);

third = floor((sm-(grating1Frames+grating2Frames))/3);
indices = (numFrameRamp+third+1):(numFrameRamp+third+1+grating1Frames);
noise(:,:,indices) = (noise(:,:,indices) + grating1) / 2;
indices = (numFrameRamp+1+grating1Frames+2*third+1):(numFrameRamp+1+grating1Frames+2*third+1+grating2Frames);
noise(:,:,indices) = (noise(:,:,indices) + grating2) / 2;

for k = (numFrameRamp+1):sm+numFrameRamp
    noiseTex(k-numFrameRamp,1) = Screen('MakeTexture', wPtr, noise(:,:,k), [], 32);
end

% sinusoidal ramps
[~, noiseTexUp]   = GenerateRampUpDownNoise(wPtr, noise(:,:,1:numFrameRamp), numFrameRamp, backColour, 1);
[~, noiseTexDown] = GenerateRampUpDownNoise(wPtr, noise(:,:,sm+numFrameRamp+1:end), numFrameRamp, backColour, 0);