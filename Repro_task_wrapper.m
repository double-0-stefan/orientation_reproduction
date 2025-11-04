% orientRelBiasWrapper_v01.m
%
% Wrapper script to control experiments measuring relative biases via %
% written by Stefan Brugger (bruggersp@cardiff.ac.uk) 07-10/24, using code   
% written by C. Teufel (teufelc@cardiff.ac.uk), 01/24
%%
clear all
n_practice = 10;
%%
initialWait = 0;
fullscreen = 0;

conds = 1:180;
waitITI = 1.25;
ISI = 0.5;
switch_Ref_Cmp = 0;
contrastRef = [1];
contrastCmp = [0.05];
durationRef = [0.3];
durationCmp = [0.3];
gaborDurRamp      = 0.05;
gaborDurUnmodPres = 0;

% set up home vs Tower
try
    cd /home/stef/OrientRelBias/
    addpath /home/stef/OrientRelBias/GeneralPurpose/
    addpath /home/stef/Psychtoolbox-3/Psychtoolbox/
    addpath /home/stef/Palamedes1_11_11/Palamedes/
    addpath /home/stef/Palamedes1_11_11/PalamedesDemos/
catch
    functionPath = fullfile('D:','PsychophysicalTesting', 'Stefan', 'OrientRelBias', 'GeneralPurpose');
    addpath(functionPath);
end

small_window = 0;
if fullscreen
    wdw = [0 0 1920 1080];
else
    if small_window
        wdw = [0 0 400 400];
    else
        wdw = [0 150 1920-550 1080-100];

    end
end
numBlocks       = 1;
AFC_offset = 1/6;
dur_mask    = 0.5;
durRespW    = 5; % response window duration; after this period a reminder is shown
%% General setup.

% Do you want to use Bits#/Display++, or normal display.
useBits = 0; % 0 - no, 1 - yes

% Do you want to use a simulated observer to run through the experiment?
simObs.useSimObs = 0;

% If using Bits#/Display++: apply LUT for Bits#/Display++.
if useBits
    ApplyLUTBitsSharp('13BitLinearLUT14-Jul-2016.txt', 'COM3');
end


% Make sure OpenGL works on the current computer and set up other aspects
% of PTB.
PsychDefaultSetup(2);

%% Determine characteristics of testing setup.

% Viewing/pixel characteristics.
pixelSize   = 0.0285; % IMPORTANT: please change if necessary
viewDist    = 90; % IMPORTANT: please change as required
pixelPerDeg = (tand(1)*viewDist)/pixelSize ; % pixels per degree of visual angle

%% Determine parameter values for stimuli and task.

% Determine characteristics of Gabor patch in degrees of visual angle.
thetaGrat  = 0; % adjusted using OpenGL during task
sfGrat     = 1; % in cycles per degree of visual angle
phaseGrat  = 0; % will be randomly assigned for each trial
sigmaEnv2  = 1/(sfGrat/1.5); % this means that 1.5*SF cycles of the grating are within the 95% of the Gaussian envelope
sigmaEnv1  = sigmaEnv2;
thetaEnv   = 0;
trimEnv    = 0.001; % ensures that the Gaussian is clipped in a region unlikely to contain any value different from 0.
yImSize    = 20;%12*sigmaEnv1; 
xImSize    = yImSize;

% Define a variable to hold the reference orientation in case this comes in
% handy later on (e.g., if we want to manipulate the orientation).
referenceOrient = 0;


% Response options.
respType01 = KbName('Space');
respType02 = KbName('q'); % to stop task
respType03 = KbName('1');
respType03a = KbName('1!'); % to indicate first interval/presence...
respType04 = KbName('2'); % ... to indicate second interval/absence.
respType04a = KbName('2@'); % ... to indicate second interval/absence.

%% Set up data directory.
dataDirName                = 'Data';
saveFolder                 = fullfile(pwd, dataDirName);
%% Request experiment and observer information.
expName = 'reproduction';

[experimentInfo, saveFile, pressedCancel] = SetUpObserverAndSaveFile(expName, saveFolder);
experimentInfo{3,3}.fullscreen = fullscreen;
experimentInfo{3,3}.conds = conds;
experimentInfo{3,3}.waitITI = waitITI;
experimentInfo{3,3}.ISI = ISI;
experimentInfo{3,3}.switch_Ref_Cmp = switch_Ref_Cmp;
experimentInfo{3,3}.contrastRef = contrastRef;
experimentInfo{3,3}.contrastCmp = contrastCmp;
experimentInfo{3,3}.durationRef = durationRef;
experimentInfo{3,3}.durationCmp = durationCmp;

saveFile1 = saveFile(length(saveFolder)+2:end);
if pressedCancel
    return
end

%% Set up method.
n_cond = length(conds);
n_contrasts = length([contrastCmp, contrastRef]);
n_rep_per_block = 1;

numTrialsBlock = n_cond * n_rep_per_block * n_contrasts;
numTrialsSubBlock = 30;

contr_conds = repmat(conds, 1, n_rep_per_block)'; % stimulus orientation
trialListGeneric = [];
% remove outermost loop if don't want to swap over response bar (reference)
% and presented stimulus (comparison)
for which_is_ref = 1:1+switch_Ref_Cmp
    trialListGeneric_all = [];
    for i = 1:length(contrastCmp)
        for j = 1:length(contrastRef)
                tl(:,1) = contr_conds;
                if which_is_ref == 1
                    tl(:,2) = contrastCmp(i);
                    tl(:,3) = contrastRef(j);
                else
                    tl(:,3) = contrastCmp(i);
                    tl(:,2) = contrastRef(j);
                end
                tl(:,4) = durationCmp(i);
                trialListGeneric_all = [trialListGeneric_all; tl];
            % end
        end
    end
    trialListGeneric = [trialListGeneric; trialListGeneric_all];
end

% Practice trials.
trialListPractGeneric = 180 * rand(max(n_practice,5), 1);
trialListPractGeneric(:,2) = contrastCmp(1);
trialListPractGeneric(:,3) = contrastRef(1);

%% Setup the screen.
% Choose screen.
screenNumber  = max(Screen('Screens'));

% Colour colour values.
backColour = 0.5;

% Bitsharp
if useBits
    % Prepare Bits.
    PsychImaging('PrepareConfiguration');
    PsychImaging('AddTask', 'General', 'FloatingPoint32Bit');
    PsychImaging('AddTask', 'General', 'EnableBits++Mono++OutputWithOverlay');

    % Open a double-buffered window.
    [wPtr, wRect] = PsychImaging('OpenWindow', screenNumber, backColour, [], [], [], [], 8); % the 8 specifies the 'multisample paramter; remove this if hardware doesn't deal with this well

    % Make sure the LUT of the computer is linear so it doesn't mess up the
    % T-lock system.
    Screen('LoadNormalizedGammaTable', wPtr, linspace(0,1,256)'*ones(1,3));

    % Load up the cLUT for the blue channel.
    overlayLUT         = hsv(256);
    overlayLUT(1, 1:3) = 128/255; % First entry - which has to be called with 0! - is average gray
    Screen('LoadNormalizedGammaTable', wPtr, overlayLUT, 2);

    % Enable overlay window.
    overlayW = PsychImaging('GetOverlayWindow', wPtr);

elseif ~useBits
    % Open a double-buffered window.
    [wPtr, wRect] = PsychImaging('OpenWindow', screenNumber, backColour, wdw, 8);
    % the 8 specifies the 'multisample paramter; remove this if hardware doesn't 
    % deal with this well
    
    overlayW = 0;
    fixColour = {[.25,.25,.75], [0.5 1 0.5]};
end
%-----------------------------------------------------------------------------

% Get monitor variables.
ifi = Screen('GetFlipInterval', wPtr); % monitor refresh rate

% Get centre.
[xCentre, yCentre] = RectCenter(wRect);

% Set text.
Screen('TextColor', wPtr, [0 0 0]);
Screen('TextSize', wPtr, 20);

%% Shut down keyboard.
ListenChar(2);

% Hide cursor.
HideCursor;

% Set priority level to maximum.
priorityLevel=MaxPriority(wPtr);
Priority(priorityLevel);

%% Define timings relative to framerate.
numFrameRamp = floor(gaborDurRamp/ifi);

%% Define stimulus and task characteristics in pixel.

% First redefine stimuli in terms of pixel rather than visual angle and
% assign all parameters to a structure.
patchChar.yImSize    = round(yImSize*pixelPerDeg);
patchChar.xImSize    = round(xImSize*pixelPerDeg);
patchChar.sigmaEnv1  = round(sigmaEnv1*pixelPerDeg);
patchChar.sigmaEnv2  = round(sigmaEnv2*pixelPerDeg);
patchChar.thetaEnv   = thetaEnv;
patchChar.trimEnv    = trimEnv;
patchChar.thetaGrat  = thetaGrat; % adjusted using OpenGL for the two polarity conditions
patchChar.lambdaGrat = (1/sfGrat)*pixelPerDeg;
patchChar.phaseGrat  = phaseGrat;
patchChar.eccPatch   = 0; % eccentricity of the patch relative to fixation

% define response 'bar'
p1 = GenerateRaisedCosineGratingBar(patchChar.yImSize, patchChar.xImSize, patchChar.lambdaGrat, 0);
p2 = GenerateRaisedCosineGratingBar(patchChar.yImSize, patchChar.xImSize, patchChar.lambdaGrat, pi);
patchChar1 = {p1, p2};

%% Set up structure to hold acquired data.
% For experiment.
blockAllData.respType    = nan(numTrialsBlock,1);
blockAllData.respCorrect = nan(numTrialsBlock,1);
blockAllData.refOrient   = nan(numTrialsBlock,1);
blockAllData.cmpOrient   = nan(numTrialsBlock,1);

% Structure to hold timings.
blockAllTimings.refInt  = zeros(numTrialsBlock,3);
blockAllTimings.cmpInt = zeros(numTrialsBlock,3);

%% Show instructions
ShowInitialText(wPtr, 1)
Screen('Flip', wPtr);
PM = [];


%% Instructions for main experiment.
instrucTextMain = 'You are now ready to commence the task.\n\nPlease press 2 twice to beigin.';
DrawFormattedText(wPtr, instrucTextMain, 'center', 'center', [], 85, [], [], 1.5);
Screen('Flip', wPtr);
KbCheckToProceed_sb(respType04, 2, respType04a)

%% Run main experiment.
practice = 0;
BlockTrialList = []; BlockAllData = [];
for blockLoop = 1:numBlocks

    breakText1 = 'Saving data... please wait.';
    breakText2 = ['You have just finished section ' num2str(blockLoop) ' out '...
            'of ' num2str(numBlocks) ' longer blocks. You can now take a longer break.\n\n'...
            'To continue please press 2 twice.'];
    rng('shuffle')
    blockTrialList = rand_order(trialListGeneric, reproduction);

    % File name for current block.
    blockSaveFile = sprintf('%s_blockNum%02d.mat', saveFile(1:end-4), blockLoop);

    % Run experiment.
    tic
    [currBlockAllData, currBlockAllTimings, currBlockTrialList, PM] = Run_repro_task(...
        wPtr, ifi, wRect, overlayW, blockTrialList, numTrialsSubBlock, waitITI, blockAllData, ...
        blockAllTimings, respType01, respType02, respType03, respType04, ...
        respType03a, respType04a, patchChar,...
        numFrameRamp, initialWait, backColour, fixColour, ...
        useBits, simObs, ISI, reproduction, practice, patchChar1, wdw,...
        psi, PM, [saveFolder, '/PM_', saveFile1]);

    DrawFormattedText(wPtr, breakText1, 'center', 'center', [], 75, [], [], 1.5);
    Screen('Flip', wPtr);

    % Save data up to current block.
    BlockTrialList = [BlockTrialList; currBlockTrialList]; 
    BlockAllData = [BlockAllData; currBlockAllData]; 
    save(saveFile, 'BlockTrialList', 'BlockAllData', 'experimentInfo', '-v7.3');

    if blockLoop<numBlocks
        
        WaitSecs(0.4);
        DrawFormattedText(wPtr, breakText2, 'center', 'center', [], 75, [], [], 1.5);
        Screen('Flip', wPtr);
        %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
        Beeper('high', 0.5, 0.5);
        if simObs.useSimObs
            WaitSecs(0.4)
        else
            KbCheckToProceed(respType04, 2)
        end
        %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
        WaitSecs(0.2);
        if useBits
            Screen('DrawDots', overlayW, [xCentre yCentre], 7, 171, [], 1);
        elseif ~useBits
            Screen('DrawDots', wPtr, [xCentre yCentre], 7, fixColour, [], 1);
        end
        vblStamp = Screen('Flip', wPtr);
        WaitSecs(1);
    end
end

%% The end.
DrawFormattedText(wPtr, 'Thank you.', 'center', 'center', [], 75, [], [], 1.5);
Screen('Flip', wPtr);
Beeper('high', 0.5, 0.5);
KbCheckToProceed(respType01, 2)

% Do same cleanup as at the end of a regular session.
Screen('CloseAll');
ShowCursor;
ListenChar(0);
Priority(0);