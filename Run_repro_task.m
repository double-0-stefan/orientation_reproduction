function [blockAllData, blockAllTimings, blockTrialListPsi, PM] = Run_repro_task(...
    wPtr, ifi, wRect, overlayW, blockTrialListPsi, numTrialsSubBlock, waitITI, ...
    blockAllData, blockAllTimings, respType01, respType02, respType03, ...
    respType04, respType03a, respType04a, patchChar, numFrameRamp, initialWait, ...
    backColour, fixColour, useBits, simObs, ISI, ...
    reproduction, practice, patchChar1, wdw, psi, PM, PM_save_file)

% Get variables.
[xCentre, yCentre] = RectCenter(wRect);

% Are there going to be subblocks within this block.
if numTrialsSubBlock > 0
    trialsToBreak = numTrialsSubBlock;
else
    trialsToBreak = length(blockTrialListPsi);
end

% Initialise variables.
thisSubBlock = 1;
numSubBlocks = length(blockTrialListPsi)/trialsToBreak;

% Draw fixation dot.
if useBits
    Screen('DrawDots', overlayW, [xCentre yCentre], 7, 171, [], 1);
elseif ~useBits
    Screen('DrawDots', wPtr, [xCentre yCentre], 7, fixColour{1}, [], 1); 
end

% Initialise time stamp and show fixation cross.
vblStamp = Screen('Flip', wPtr);
WaitSecs(1.5);

for thisTrial = 1:size(blockTrialListPsi,1)

    % Include option to stop the task.
    [~, ~, keyCode]=KbCheck;
    if keyCode(respType02)==1
        break
    end
    
    % Get trial parameters.
    cmpOrient = blockTrialListPsi(thisTrial,1);
    refOrient = [];
    contrastRef = blockTrialListPsi(thisTrial,3);
    contrastCmp = blockTrialListPsi(thisTrial,2);
    gaborDurUnmodPresCmp = blockTrialListPsi(thisTrial,4);

    % Present a trial.
    [blockAllData, blockAllTimings] = PresentTrial_Repro(wPtr, wRect, ifi, overlayW, backColour, ...
        patchChar, numFrameRamp, cmpOrient, refOrient, initialWait,...
        thisTrial,blockAllData,...
        blockAllTimings, vblStamp, fixColour, useBits, contrastRef, contrastCmp, ISI, ...
        patchChar1, wdw, gaborDurUnmodPresCmp);

    WaitSecs(waitITI);
    if useBits
        Screen('DrawDots', overlayW, [xCentre yCentre], 7, 86, [], 1);
    elseif ~useBits
        Screen('DrawDots', wPtr, [xCentre yCentre], 7, fixColour{1}, [], 1);
    end
    vblStamp = Screen('Flip', wPtr);
    
    if practice == 0
        if mod(thisTrial, trialsToBreak)==0 && thisSubBlock<numSubBlocks
            breakText1 = 'Saving data... please wait.';
            breakText2 = ['You have just finished section ' num2str(thisSubBlock) ' out '...
                'of ' num2str(numSubBlocks) ' sections in the current block. You can now take a brief break.\n\n'...
                'To continue please press 2 twice.'];
            if useBits
                Screen('DrawDots', overlayW, 0);
            end
            WaitSecs(0.4);
            DrawFormattedText(wPtr, breakText1, 'center', 'center', [], 75, [], [], 1.5);
            Screen('Flip', wPtr);
            
            DrawFormattedText(wPtr, breakText2, 'center', 'center', [], 75, [], [], 1.5);
            Screen('Flip', wPtr);
            if simObs.useSimObs
                WaitSecs(0.4)
            else
                KbCheckToProceed_sb(respType04, 2, respType04a)
            end
            %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
            WaitSecs(0.2);
            if useBits
                Screen('DrawDots', overlayW, [xCentre yCentre], 7, 171, [], 1);
            elseif ~useBits
                Screen('DrawDots', wPtr, [xCentre yCentre], 7, fixColour{1}, [], 1);
            end
            vblStamp = Screen('Flip', wPtr);
            thisSubBlock = thisSubBlock + 1;
            WaitSecs(2.5);
        end
    end
end