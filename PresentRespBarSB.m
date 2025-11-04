% PresentRespBar.m
%
% Presents a respons bar to indicate orientation.
%
% INPUT
% wPtr              - PTB window pointer
% wRect             - window rectangle for screen
% barTex            - texture handle for the bar
% circRad           - radius of circle around bar
%
% OUTPUT
% barAngle          - angle of bar from horizontal in degrees (3 o'clock is
%                     0 deg, 6 o'clock 90 deg, etc)
% barStartPos       - start angle of bar
%
% written by C. Teufel (teufelc@cardiff.ac.uk), 06/16


function [barAngle, barStartPos, vblStamps] = PresentRespBarSB(wPtr, barTex, circRad, ...
    theta, xC, yC, fixColour, xCentre, yCentre)
ifi = Screen('GetFlipInterval', wPtr); % monitor refresh rate

bartex_after = barTex{2};
% bartex_after_ramp_in = bartex_after{2};
bartex_after_ramp_out = bartex_after{3};
bartex_after = bartex_after{1};

barTex = barTex{1};
barTex_ramp_in = barTex{2};
% barTex_ramp_out = barTex{3};
barTex = barTex{1};

% barStartPos = theta;

%% set mouse to position based on theta
          barStartPos = theta + 90 + 2*(rand - 0.5)*45;
mouseOffset = [cosd(barStartPos), sind(barStartPos)];
mouseOffsetNorm = mouseOffset/norm(mouseOffset)*circRad;
SetMouse(mouseOffsetNorm(1,1)+xC, mouseOffsetNorm(1,2)+yC);

%% Ramp in...
for rampLoop = 1:length(barTex_ramp_in)
    Screen('DrawTexture', wPtr, barTex_ramp_in(rampLoop, 1), [], [], barStartPos);
    Screen('DrawDots', wPtr, [xCentre yCentre], 7, fixColour{2}, [], 1);
    vblStamp = Screen('Flip', wPtr); 
end
% Full contrast
Screen('DrawTexture', wPtr, barTex, [], [], barStartPos);
Screen('DrawDots', wPtr, [xCentre yCentre], 7, fixColour{2}, [], 1);

%% Check mouse position and update bar until response.
mouseResp = 0;
escapeKey = KbName('ESCAPE');
barAngle = barStartPos;
SetMouse(xC, yC);
while mouseResp == 0

    % % Get current mouse coordinates and determine position wrt centre.
    [mouseX, ~, mouseClicks] = GetMouse;

    barAngle = barAngle + mouseX-xC;
    SetMouse(xC, yC);

    %%% Show bar in new orientation.
    Screen('DrawTexture', wPtr, barTex, [], [], barAngle);
    Screen('DrawDots', wPtr, [xCentre yCentre], 7, fixColour{2}, [], 1);
    vblStamp = Screen('Flip', wPtr, vblStamp+1.5*ifi);
    
    mouseResp = any(mouseClicks);
    [~,~, keyCode] = KbCheck;
    if keyCode(escapeKey)
        ShowCursor;
        sca;
        Screen('CloseAll')
        ListenChar(0);
        return
    end
    
end

% Proceed only once mouse is released.
mouseDown = 1;
while mouseDown == 1
    [~, ~, mouseClicks] = GetMouse;
    mouseDown = any(mouseClicks);
end
%% Present bar with opposite phase
Screen('DrawTexture', wPtr, bartex_after, [], [], barAngle);
Screen('DrawDots', wPtr, [xCentre yCentre], 7, fixColour{2}, [], 1);
vblStamps.Final = Screen('Flip', wPtr);
%% Ramp down in final orientation.
for rampLoop = 1:length(bartex_after_ramp_out)
    Screen('DrawTexture', wPtr, bartex_after_ramp_out(rampLoop, 1), [], [], barAngle);
    Screen('DrawDots', wPtr, [xCentre yCentre], 7, fixColour{2}, [], 1);
    vblStamps.Final = Screen('Flip', wPtr); 
end