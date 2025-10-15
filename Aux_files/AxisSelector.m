axis = questdlg("Choose Inspected Axis", "Pitch or Yaw Selector", 'Pitch', 'Yaw', 'None', 'None');

switch axis
    case 'Pitch'
        h = msgbox([axis ' Selected']);
        x_min = 250;
        x_max = 310;
        dataFile =uigetfile('./Data/Pitch_*.csv', 'Select File:'); % choose file
    case 'Yaw'
        h = msgbox([axis ' Selected']);
        x_min = 264;
        x_max = 276;
        dataFile =uigetfile('./Data/Yaw_*.csv', 'Select File:'); % choose file
        
    case 'None'
        h = msgbox('Nothing Selected -- Crashing ....', 'Error', 'error');
        error('Next Time Choose a Seeker Type');
        
end
    
pause(2);
close(h);