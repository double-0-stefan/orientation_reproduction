% ApplyLUTBitsSharp.m
%
% Applies the 13 Bit LUT stored on the Bits hardware.
%
% INPUT
% nameLUT           - string of .txt file holding the LUT
% namePort          - string of port name that connects to Bits device (on 
%                     Windows e.g., COM4)
% OUTPUT
% n/a
%
% written by C. Teufel, 04/15

function  ApplyLUTBitsSharp(nameLUT, namePort)

% Create a serial port object.
s1 = serial(namePort);

% Open port.
fopen(s1);

% Apply LUT.
fprintf(s1, [sprintf('$enableGammaCorrection = [%s]', nameLUT), 13]);

% Clean up.
fclose(s1);
clear s1;