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

function [gaborTex, gaborTexUp, gaborTexDown] = GenerateGaborAndRamp_2AFC(wPtr, gaborPatchGeneral_cmp, contrastCmp, ...
    numFrameRamp, backColour, gaborPatchGeneral_ref, contrastRef, ref_left, padding)

if isempty(gaborPatchGeneral_ref)
    gaborPatchGeneral_ref = ones(size(gaborPatchGeneral_cmp));
    gaborPatchGeneral_ref = 0.5;
end

backMatrix     = ones(size(gaborPatchGeneral_ref))*backColour;

alphaModulator = ones(size(gaborPatchGeneral_cmp))*contrastCmp;
gaborPatchGeneral_cmp     = gaborPatchGeneral_cmp.*alphaModulator + backMatrix.*(1-alphaModulator);

alphaModulator = ones(size(gaborPatchGeneral_ref))*contrastRef;
gaborPatchGeneral_ref     = gaborPatchGeneral_ref.*alphaModulator + backMatrix.*(1-alphaModulator);

if padding > 1
    pad = gaborPatchGeneral_ref;
    pad(:) = 0.5;
    % how many sections of padding to we want
    padd = [];
    for p = 1:padding/2
        padd = [padd, pad];
    end
    pad = padd;
else
    pad = [];
end

if ref_left
    gaborPatchGeneral = [pad, gaborPatchGeneral_ref, gaborPatchGeneral_cmp, pad];
else
    gaborPatchGeneral = [pad, gaborPatchGeneral_cmp, gaborPatchGeneral_ref, pad];
end

% Generate texture of full Gabor and ...
gaborTex = Screen('MakeTexture', wPtr, gaborPatchGeneral);

% ... a sinusoidal ramp.
[~, gaborTexUp]   = GenerateRampUpDown(wPtr, gaborPatchGeneral, numFrameRamp, backColour, 1);
[~, gaborTexDown] = GenerateRampUpDown(wPtr, gaborPatchGeneral, numFrameRamp, backColour, 0);