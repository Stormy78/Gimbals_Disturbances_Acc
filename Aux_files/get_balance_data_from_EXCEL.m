function get_balance_data_from_EXCEL()

% Reformates files recorded from ELMO EAS to format to be readed using
% 'Balance Check Script\n'
% file name convention is axis_sometext_unitPose
% axis: Yaw or Pitch
% unitPose: Xdwn, Ydwn, Zdwn

validAxis = {'Yaw', 'Pitch'};
validPose = {'Xdwn', 'Ydwn', 'Zdwn'};



%% Get files
[innerDataFileName,innerDataPathName] = uigetfile('YAW_*.csv', 'Select File:'); % choose file
tmp = strfind(innerDataFileName, '_');
innerAxis = innerDataFileName(1:tmp(1)-1);
innerPose = innerDataFileName(tmp(end)+1:end-4);


[outerDataFileName,outerDataPathName] = uigetfile(fullfile(innerDataPathName,['PITCH_*_' innerPose '.csv']), 'Select File:'); % choose file
tmp = strfind(outerDataFileName, '_');
outerAxis = outerDataFileName(1:tmp(1)-1);
outerPose = outerDataFileName(tmp(end)+1:end-4);

% Check valid file Name

for i = {innerAxis, outerAxis}
    if ~any(contains(lower(validAxis), lower(i{:})))
        error('%s - unknown Axis Type', i{:});
    end
end

for i = {innerPose, outerPose}
    if ~any(contains(lower(validPose), lower(i{:})))
        error('%s - unknown Pose Type', i{:});
    end
end

%% Get Yaw data

innerData = csvRead(fullfile(innerDataPathName,innerDataFileName), 36);
critPoints = innerData.Index(ischange(innerData.PositionCommand,'linear','Threshold',5));
Index2Extract = critPoints(1):critPoints(3);

balance.inner.Position = innerData.Position(Index2Extract);
balance.inner.VelocityCommand = innerData.VelocityCommand(Index2Extract);
balance.inner.ActiveCurrent = innerData.ActiveCurrent(Index2Extract);
balance.inner.Mode = ones(size(balance.inner.Position));
balance.inner.Time = innerData.Time(Index2Extract);


%% Outer Axis - Pitch

outerData = csvRead(fullfile(outerDataPathName,outerDataFileName), 36);
critPoints = outerData.Index(ischange(outerData.PositionCommand,'linear','Threshold',5));
Index2Extract = critPoints(1):critPoints(3);

balance.outer.Position = outerData.Position(Index2Extract);
balance.outer.VelocityCommand = outerData.VelocityCommand(Index2Extract);
balance.outer.ActiveCurrent = outerData.ActiveCurrent(Index2Extract);
balance.outer.Mode = ones(size(balance.outer.Position));
balance.outer.Time = outerData.Time(Index2Extract);

%% Report

[~, fileName, ~] = fileparts(['balance_', innerDataFileName(5:end)]);

save(fullfile(innerDataPathName, fileName), 'balance');


h = msgbox(sprintf('file: \n %s \n created at: \n %s', ['balance_', innerDataFileName(5:end)], innerDataPathName) );

pause(2);
close(h);

clear

end