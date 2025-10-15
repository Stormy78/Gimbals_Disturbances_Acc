axis = questdlg("Choose Inspected Axis", "Pitch or Yaw Selector", 'Pitch', 'Yaw', 'None', 'None');

g = 9.81; %[m_s2]

switch axis
    case 'Pitch'
        h = msgbox([axis ' Selected']);
        x_min = -4; % -8
        x_max = 4;% -62
        
        Kt = 50e-3;

        [fileName, filePath] =uigetfile('Pitch_*.csv', 'Select File:'); % choose file
    case 'Yaw'
        h = msgbox([axis ' Selected']);
        x_min = -4; % -10
        x_max = 4; % 10

        Kt = 50e-3;

        [fileName, filePath] =uigetfile('Yaw_*.csv', 'Select File:'); % choose file
        
    case 'None'
        h = msgbox('Nothing Selected -- Crashing ....', 'Error', 'error');
        error('Next Time Choose a Seeker Type');
        
end
    
pause(2);
close(h);