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

function [gaborTex, gaborTexUp, gaborTexDown] = GenerateGaborAndRamp(wPtr, gaborPatch, currContrast, ...
    numFrameRamp, backColour)

% if currContrast ~= 1
alphaModulator = ones(size(gaborPatch))*currContrast;
backMatrix     = ones(size(gaborPatch))*backColour;
gaborPatch     = gaborPatch.*alphaModulator + backMatrix.*(1-alphaModulator);
% end

% Generate texture of full Gabor and ...
gaborTex = Screen('MakeTexture', wPtr, gaborPatch);

% ... a sinusoidal ramp.
[~, gaborTexUp]   = GenerateRampUpDown(wPtr, gaborPatch, numFrameRamp, backColour, 1);
[~, gaborTexDown] = GenerateRampUpDown(wPtr, gaborPatch, numFrameRamp, backColour, 0);