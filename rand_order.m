function blockTrialList = rand_order(trialListGeneric, reproduction)    

    permIndex         = randperm(size(trialListGeneric,1));
    blockTrialList = trialListGeneric(permIndex,:);
    t = 1;
    i = 0;
    while true
        i = i+1;
        if reproduction
            col = 1;
            lim = 45;
        else
            col = 3;
            lim = 0.05;
        end
        try
            if abs(blockTrialList(t, col) - blockTrialList(t+1,col)) < lim || ...
                abs(blockTrialList(t, col) - blockTrialList(t+1,col)) > 180 - lim

                blockTrialList = [blockTrialList(1:t,:); 
                                    blockTrialList(t+2:end,:); 
                                    blockTrialList(t+1,:)];
            else
                T = t;
                t = t + 1;
            end
            if i > 10000
                t
                break
            end
        catch
            break
        end
    end