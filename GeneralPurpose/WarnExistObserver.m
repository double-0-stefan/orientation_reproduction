% WarnExistObserver.m
%
% This function warns if a file with an identical name already exists (to
% be used for saving data of stimulus presentation scripts).
%
% INPUT
% nameFile          = name of file; if this is provided as fullname file
%                     then folder shouldn't be specified 
% nameFolder        = name of folder that should be checked for file name
% 
% OUTPUT
% overwriteFile        = 1 for yes, 0 for no
%
% written by C. Teufel, 01/13
% clean up a bit by C. Teufel, 11/15
% changed to check for obserer by C. Teufel

function [overwriteFile]=WarnExistObserver(nameFolder, nameObs)
overwriteFile = 1;

% Get names of files in save directory.
fileNames = ListNames(nameFolder, '.mat');

for fileLoop = 1:length(fileNames)
    if strcmp(nameObs,  fileNames{fileLoop}(1:4))
        resp=questdlg({['Files for the observer ''' nameObs ''' already exists.']; 'Do you want to overwrite them?'},...
            'Duplicate warning','cancel','ok','ok');
        if ~strcmp(resp,'ok') % abort experiment if overwriting was not confirmed
            overwriteFile=0;
        end
        return
    end
end





