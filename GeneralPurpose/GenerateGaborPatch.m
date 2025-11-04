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

function [gaborPatch] = GenerateGaborPatchSB(yImSize, xImSize, sigmaEnv1, sigmaEnv2, ...
    thetaEnv, trimEnv, thetaGrat, lambdaGrat, phaseGrat, bar)

[X,Y]       = meshgrid(-yImSize/2:yImSize/2-1,-xImSize/2:xImSize/2-1);

% Rotate co-ordinates.
Xt          = X.*(cos(pi-thetaEnv)) + Y.*(sin(pi-thetaEnv));
Yt          = Y.*(cos(pi-thetaEnv)) - X.*(sin(pi-thetaEnv));
Xt2         = X.*(cos(pi/2-thetaGrat)) + Y.*(sin(pi/2-thetaGrat));

gaussEnv    = exp(-(Xt.*Xt)/(2*sigmaEnv1*sigmaEnv1)-(Yt.*Yt)/(2*sigmaEnv2*sigmaEnv2));
gaussEnv(gaussEnv<trimEnv)    = 0; 
gaborMatrix = cos(Xt2.*((2*pi)/lambdaGrat)+phaseGrat).* gaussEnv;

if bar
    gaussEnv2    = exp(-(Xt.*Xt)/(2*sigmaEnv2*sigmaEnv2)-(Yt.*Yt)/(2*sigmaEnv2*sigmaEnv2));
    gaussEnv2(gaussEnv2<trimEnv)    = 0; 
    gaborMatrix2 = cos(Xt2.*((2*pi)/lambdaGrat)+phaseGrat).* gaussEnv2;

    a = 1:length(gaborMatrix);
    a = a(sum(gaborMatrix,1) > 0);
    blob = gaborMatrix2(:,sum(gaborMatrix2,1) > 0);

    gaborMatrix(:, max(a)+2 : max(a)+1+size(blob,2)) = blob;
end

gaborPatch  = (gaborMatrix+1)./2;


