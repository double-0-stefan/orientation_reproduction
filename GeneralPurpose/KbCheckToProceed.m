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
% edited by sb 09/24

function KbCheckToProceed(respType, numResp)

for respLoop = 1:numResp
    keyCode = zeros(1, 255);
    while keyCode(respType)==0
        [~, ~, keyCode]=KbCheck;
    end
    while KbCheck
    end
end

% function KbCheckToProceed(respType, numResp)
% 
% for respLoop = 1:numResp
%     keyCode = zeros(1, 255);
%     while sum(keyCode) %sb: any key
%         [~, ~, keyCode]=KbCheck;
%     end
%     while sum(keyCode) %sb: any key
%         [~, ~, keyCode]=KbCheck;
%     end
%     while KbCheck
%     end
% end
