% RequestObsExpInfo.m
%
% Requests input of observer and experiment information (to be used at the
% start of an experiment).
%
% written by C. Teufel, 01/2013
% changed by C. Teufel to simplify 11/2015

% INPUT
% expName         - string specifying name of the experiment 
%
% OUTPUT
% outputSetupInfo - cell array containing information about observer and
%                   experiment

function [outputSetupInfo]=RequestObsExpInfo(expName)
dlgPrompt={'Enter experiment name',...
    'Enter date',...
    'Enter observer id',...
    'Enter gender',...
    'Enter age'};
dlgTitle = 'Setup';
dlgNumLines = 1;
dlgDefaultExp = {expName,date,'observer id','m/f/other','age'};
dlgOptions.Resize='on';
dlgOptions.WindowStyle='normal';
dlgOptions.Interpreter='tex';
outputSetupInfo=inputdlg(dlgPrompt,dlgTitle,dlgNumLines,dlgDefaultExp,dlgOptions);