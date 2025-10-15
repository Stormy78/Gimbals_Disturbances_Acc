switch skrTypeSelect
    case 'EO'
        
        UNBxIN = KT_AX1*(ZdwnAX1_mod.Fit.p2 - YdwnAX1_mod.Fit.p2) /(G) *10^6;
        UNByTOT = KT_AX2*(XdwnAX2_mod.Fit.p2 - ZdwnAX2_mod.Fit.p2) /(G) *10^6;
        UNBzIN = KT_AX1*(YdwnAX1_mod.Fit.p2 - XdwnAX1_mod.Fit.p2) /(G) *10^6;
        UNBzTOT = KT_AX2*(YdwnAX2_mod.Fit.p2 - XdwnAX2_mod.Fit.p2) /(G) *10^6;
        
        figure
        imshow(imresize(imread('EO_BALANCE_POSITIONS.jpg'), 0.5));
        
        mh = msgbox({sprintf('UNBxIN is: %.1f [gm mm] \n', UNBxIN);...
            sprintf('UNByTOT is: %.1f [gm mm] \n', UNByTOT);...
            sprintf('UNBzIN is: %.1f [gm mm] \n', UNBzIN);...
            sprintf('UNBzTOT is: %.1f [gm mm] \n', UNBzTOT);...
            sprintf('IqDirAX1/IqDirAX2 is: %d / %d \n', Iq_dirAX1, Iq_dirAX2);...
            sprintf('KTAX1/KTAX2 is: %.1f / %.1f [mNm] \n', KT_AX1*1e3, KT_AX2*1e3);}, 'results Window');
        th = findall(mh, 'Type', 'text');
        mh.Position([3,4]) = [300, 200];
        th.FontSize = 10;
        
        
        
    case {'EM','Other'}
        UNBxIN = KT_AX1*(ZdwnAX1_mod.Fit.p2 - YdwnAX1_mod.Fit.p2) /(G) *10^6;
        UNBzIN = KT_AX2*(ZdwnAX2_mod.Fit.p2 - YdwnAX2_mod.Fit.p2) /(G) *10^6;
        UNBzTOT = KT_AX2*(YdwnAX2_mod.Fit.p2 - XdwnAX2_mod.Fit.p2) /(G) *10^6;
        UNBy = KT_AX1*(XdwnAX1_mod.Fit.p2 - ZdwnAX1_mod.Fit.p2) /(G) *10^6;
        
        figure
        imshow(imresize(imread('EM_BALANCE_POSITIONS.jpg'), 0.5));
        
        mh = msgbox({sprintf('UNBz is: %.1f [gm mm] \n', UNBzTOT);...
            sprintf('UNBy is: %.1f [gm mm] \n', UNBy);...
            sprintf('UNBxTOTAL is: %.1f [gm mm] \n', UNBzIN);
            sprintf('UNBxIN is: %.1f [gm mm] \n', UNBxIN);
            sprintf('IqDirAX1/IqDirAX2 is: %d / %d \n', Iq_dirAX1, Iq_dirAX2);
            sprintf('KTAX1/KTAX2 is: %.1f / %.1f [mNm] \n', KT_AX1*1e3, KT_AX2*1e3);}, 'results Window');
        th = findall(mh, 'Type', 'text');
        mh.Position([3,4]) = [300, 200];
        th.FontSize = 10;
        
end