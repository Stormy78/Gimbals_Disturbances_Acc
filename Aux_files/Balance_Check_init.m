% Script Configs Gimbal Params for Balancing Calculations

skrTypeSelect = questdlg("Please Choose Seeker Type for Init", "Seeker Selector", 'EO', 'EM', 'Other' , 'EM');

% Constants and Generic Parameters
G = 9.81;
SINGLE_SIDE_ANGLE_SPAN = 5.0;
DEBUG_PLOTS_ENABLE=1;
FORCE_LOAD = 1;

switch skrTypeSelect
    case 'EO'
        h = msgbox([skrTypeSelect ' Selected']);
        
        %motors
        KT_AX1 = 21e-3;
        KT_AX2 = 57e-3;
        
        Iq_dirAX1 = 1;
        Iq_dirAX2 = 1;
        
        scaleToDeg = 180/pi;
           
    case 'EM'
        h = msgbox([skrTypeSelect ' Selected']);
        %motors
        
%         % skr1
%         KT_AX1 = 36.4e-3; %Nm/A 35 - Bental, 50 - SEU
%         KT_AX2 = 43.5e-3;
        
        %skr2
        KT_AX1 = 42.4e-3; %Nm/A 35 - Bental, 50 - SEU
        KT_AX2 = 39.0e-3;
        
        Iq_dirAX1 = -1;
        Iq_dirAX2 = -1;
        
        scaleToDeg = 180/pi;
        
    case 'Other'
        h = msgbox([skrTypeSelect ' Selected']);
        %motors
        
        KT_AX1 = 50e-3; %Nm/A 35 - Bental, 50 - SEU
        KT_AX2 = 50e-3;
        
        Iq_dirAX1 = 1;
        Iq_dirAX2 = 1;     
        scaleToDeg = 1;
end

pause(2);
close(h);