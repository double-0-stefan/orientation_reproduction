% SetUpObserverAndSaveFile.m
%
% Function that asks for observer and experiment information, checks
% whether data for the observer already exist, warns if data will be
% overwritten, and sets up a name for a file to save data.
%
% written by C. Teufel, 05/15
%
% INPUT
% expName           - experiment name
% saveFolder        - path to directory where data should be saved
%
% OUTPUT
% experimentInfo    - cell array holding info about observer and experiment
% saveFile          - file name under which data will be saved
% pressedCancel     - flag whether experimenter aborted setup

function [experimentInfo, saveFile, pressedCancel] = SetUpObserverAndSaveFile(expName, saveFolder)

pressedCancel = 0;

% Get info.
[setupInfo] = RequestObsExpInfo(expName);

% Stop if experimenter pressed 'cancel' or didn't specify observer id or handendess.
if isempty(setupInfo) ||...
        (strcmp(setupInfo{3}, 'observer id') ||...
        strcmp(setupInfo{3},char.empty(1,0)))
    disp('Setup information is invalid')
    pressedCancel  = 1;
    saveFile       = [];
    experimentInfo = [];
    return
else
    
    % Get date and time.
    expDate = fix(clock);
    
    % Set up variables to save data.
    experimentInfo = {'Date/Time' 'Experiment' 'ObserverID' 'Gender' 'Age';...
        expDate setupInfo{1} setupInfo{3} setupInfo{4} setupInfo{5}};
    
    % Set up file name to save data.
    saveFile = fullfile(saveFolder, sprintf('%s_%s.mat', setupInfo{3}, expName));
    
    % Warn if data for observer id already exist.
    [overwriteFile] = WarnExistObserver(saveFolder, setupInfo{3});
    if ~overwriteFile % Abort experiment if experimenter pressed cancel.
        disp('Experiment aborted')
        pressedCancel  = 1;
        return
    end
end