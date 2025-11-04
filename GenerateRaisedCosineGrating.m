% GenerateGaborPatch.m
%
% Generates a single Gabor patch. The final image is scaled to lie between
% 0 and 1. The output is always at max contrast, so contrast has to be 
% modulated using alpha blending.
% 
% written by C. Teufel, 10/13
% 
% INPUT
% yImSize       - y size of image in which Gabor is considered (in pixel)
% yImSize       - x size of image in which Gabor is considered (in pixel)
% sigmaEnv1     - sigma of envelope in y dimension in pixel 
% sigmaEnv2     - sigma of envelope in x dimension in pixel
% thetaEnv      - orientation of envelope 
% trimEnv       - set Gaussian envelope values below trimEnv to 0 
% thetaGrat     - orientation of grating (-pi/2 - grating extends in x
%                 direction to right; 0 - grating extends in y
%                 direction upwards; pi/2 - grating extends in x direction 
%                 to left; pi - grating extends in y direction downwards
% lambdaGrat    - wavelength of grating in pixel
% phaseGrat     - phase of grating (0 - centre of image in positive cosine 
%                 phase; pi - centre of image in negative cosine phase;
%                 pi/2 - centre of image in ascending sine phase; -pi/2 -
%                 centre of image in a descending sine phase)
% OUTPUT
% gaborPatch    - output matrix Gabor patch

function [gratingWindowed, center] = GenerateRaisedCosineGrating(yImSize, xImSize, theta, ...
    lambda, phase)

radius = yImSize * 1/15; % Radius of the circular region
fadeRadius = yImSize * 1/15;

center = [0, 0];

% Create a meshgrid for the grating
[x, y] = meshgrid((-yImSize/2:yImSize/2-1), (-xImSize/2:xImSize/2-1));

% Compute the grating pattern
grating = cos(2*pi/lambda * (x*cosd(theta-90) + y*sind(theta-90)) + phase);

% Compute the distance from each point to the center of the circular region
distance = sqrt((x - center(1)).^2 + (y - center(2)).^2);

% apply the window and the fade window
circularRegion = distance <= radius;
fadeRegion = distance > radius & distance <= radius + fadeRadius;
fadeFactor = 0.5 + 0.5 * cos(pi * (distance(fadeRegion) - radius)/fadeRadius);
gratingWindowed = grating .* circularRegion;
gratingWindowed(fadeRegion) = grating(fadeRegion) .* fadeFactor;
gratingWindowed  = (gratingWindowed+1)./2;