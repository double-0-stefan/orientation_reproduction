
function  [blockAllData, allTimings] = PresentTrial_Repro(wPtr, wRect, ifi, overlayW, ...
    backColour, patchChar, numFrameRamp, cmpOrient, refOrient, ...
    initialWait, thisTrial,blockAllData, allTimings, vblStamp, fixColour, useBits, ...
    contrastRef, contrastCmp, ISI, patchChar1, wdw, gaborDurUnmodPresCmp)

% Determine centre of screen.
[xCentre, yCentre] = RectCenter(wRect);

% Calculate frames for fixation dot colour change.
initialWaitFrames = floor(initialWait/ifi);

%% Generate stimuli %%
%%%%%%%%%% Comparison %%%%%%%%%%%%%%%
patchChar.phaseGrat = rand * pi;
gaborPatchGeneral = GenerateRaisedCosineGrating(patchChar.yImSize, patchChar.xImSize, ...
        cmpOrient, patchChar.lambdaGrat, patchChar.phaseGrat);

[gaborTexCmp, gaborTexUpCmp, gaborTexDownCmp] = ...
    GenerateGaborAndRamp(wPtr, gaborPatchGeneral, contrastCmp, numFrameRamp, backColour);
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    
%%%%%%%%%% Reference %%%%%%%%%%%%%%
[p1, p1up, p1down] = GenerateGaborAndRamp(wPtr, patchChar1{1}, contrastRef, numFrameRamp, backColour);
p1 = {p1, p1up, p1down};
[p2, p2up, p2down] = GenerateGaborAndRamp(wPtr, patchChar1{2}, contrastRef, numFrameRamp, backColour);
p2 = {p2, p2up, p2down};
if rand >= 0.5
    P = {p1,p2};
else
    P = {p2,p1};
end
%%%%%%%%%%%%%%%%%%%%%%%

%%%%%%%% present stimuli %%%%%%%%%%%%%%%%%%%
[vblStampsNoSig]   = PresentGratingDot(wPtr, ifi, vblStamp, numFrameRamp, ...
gaborDurUnmodPresCmp, 0, gaborTexCmp, gaborTexUpCmp, gaborTexDownCmp, ...
initialWait, fixColour, xCentre, yCentre);

WaitSecs(ISI);

if useBits
    Screen('DrawDots', overlayW, [xCentre yCentre], 7, 86, [], 1);
elseif ~useBits
    Screen('DrawDots', wPtr, [xCentre yCentre], 7, fixColour{1}, [], 1);
end
Screen('Flip', wPtr, vblStampsNoSig.Final+(initialWaitFrames-0.5)*ifi);

    
%%% Present reference %%%
[barAngle, barStartPos, vblStampsSig] = PresentRespBarSB(wPtr, P, 175, ...
        cmpOrient, wdw(1)+(wdw(3)-wdw(1))/2, wdw(2)+(wdw(4)-wdw(2))/2, ...
        fixColour, xCentre, yCentre);
        
if barAngle > 180
    barAngle = barAngle - 180;
end
blockAllData.barOrient(thisTrial,1) = barAngle;
blockAllData.refOrientStart(thisTrial,1) = barStartPos;

if useBits
        Screen('DrawDots', overlayW, [xCentre yCentre], 7, 86, [], 1);
elseif ~useBits
    Screen('DrawDots', wPtr, [xCentre yCentre], 7, fixColour{1}, [], 1);
end
Screen('Flip', wPtr, vblStampsSig.Final+(initialWaitFrames-0.5)*ifi);
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% try 
    blockAllData.refOrient(thisTrial,1) = refOrient;
% catch
% end
% try
    blockAllData.cmpOrient(thisTrial,1) = cmpOrient;
% catch
% end