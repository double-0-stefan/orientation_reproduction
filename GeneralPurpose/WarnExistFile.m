% WarnExistFile.m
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

function [overwriteFile]=WarnExistFile(nameFile, nameFolder)
overwriteFile = 1;

if nargin == 2
    nameFile = fullfile(nameFolder, nameFile);
end

if iscell(nameFile)
    nameFile = nameFile{:};    
end

if exist(nameFile,'file')
    if nargin == 2
        name = nameFile;
    elseif nargin == 1
        [path, name] = fileparts(nameFile);
    end   
    resp=questdlg({['The file ' name ' already exists.']; 'Do you want to overwrite it?'},...
            'Duplicate warning','cancel','ok','ok');    
    if ~strcmp(resp,'ok') % abort experiment if overwriting was not confirmed
        overwriteFile=0;
    end
end





