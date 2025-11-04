% ListNames.m
% 
% This function lists names of files with a specific format in a 
% pre-specified folder.
%
% written by C. Teufel, 01/12

function [Name] = ListNames(Folder, format, fileBeginning)

if nargin==2
    fileBeginning='*';
end

% List all files of a specific format in the folder.
Files=dir(sprintf('%s%c%s%s', Folder, filesep, fileBeginning, format));

Name=cell(size(Files,1),1); % initiate variable Name

for i=1:size(Files,1)
    
    Name(i,1)={Files(i).name};

end
    
    

 


