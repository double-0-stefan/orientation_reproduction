% KbCheckToProceed.m
%
% Checks keyboard and proceeds after certain number of key presses and
% releases.
% 
% INPUT
% respType          - which response key
% numResp           - number of responses
%
% OUTPUT
% n/a
%
% written by C. Teufel, 05/16
% edited by sb 09/24 - to have 2 options for key press

function KbCheckToProceed_sb(respType, numResp, respType2)

for respLoop = 1:numResp
    keyCode = zeros(1, 255);
    while (keyCode(respType) == 0 && (~exist("respType2", "var") || keyCode(respType2) == 0))
        [~, ~, keyCode] = KbCheck;
    end
    while KbCheck
    end
end