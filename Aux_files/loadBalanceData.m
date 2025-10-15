% Create Aux. Vectors

% 3 - station test: Xdown == pos1, Ydown == pos2, Zdown == pos3
posNames = {'Xdwn', 'Ydwn', 'Zdwn'};
basicNames = {'XdwnAX1', 'XdwnAX2', 'YdwnAX1', 'YdwnAX2','ZdwnAX1', 'ZdwnAX2'};

lab_path = '\\rafael.local\cloud\Division\moa\39820\moa_39820_ar3\SkyCeptor\Integration_LAB\Integration_Recordings\';

[fileName,pathName] = uigetfile([lab_path '*' posNames{1} '.mat'],'Choose 1st of 3 Balance data files');
commonFileName = fileName(1:end-9);

for i = 1:numel(posNames)
    
    try
        load(fullfile(pathName,[commonFileName '_' posNames{i}]));
    catch ME
        error('No matching .mat exists')
    end
    
    eval([basicNames{(2*i-1)} ' = balance.inner;'])
    eval([basicNames{(2*i)} ' = balance.outer;'])
        
end