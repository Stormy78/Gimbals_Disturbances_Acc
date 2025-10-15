% Proccessing all TimeTables
% 1. Filtering
% 
% 3. Trim partial movements
% 4. Averaging Repetitions
% 5. Fitting Line for Avareged Vectors

for i = 1:numel(basicNames)
    
    eval(['dataRaw =' basicNames{i} ';']); % i_datatime --> dataRaw for processing
       
    % Step1 - Apply filter to ActiveCurrent --> FiltActiveCurrent
    dt = mean(diff(dataRaw.Time));
    
    if ~isempty(strfind(basicNames{i}, "AX1"))
        dataRaw.FiltActiveCurrent = move1Filter(dataRaw.ActiveCurrent, dt)*Iq_dirAX1;
    
    else
        dataRaw.FiltActiveCurrent = move1Filter(dataRaw.ActiveCurrent, dt)*Iq_dirAX2;
    end
    
    dataRaw.Index = (1:numel(dataRaw.FiltActiveCurrent))';
    
    % Step2 - Converting Angles to Degrees
    dataRaw.Position = scaleToDeg*(dataRaw.Position);
    
    % Step4 - Averaging for repetitions and Separate POS and NEG moves
    theta_vec = (-SINGLE_SIDE_ANGLE_SPAN:0.1:SINGLE_SIDE_ANGLE_SPAN)';
    
    
    posAngleVec = dataRaw.Position(dataRaw.VelocityCommand>0);
    [posAngleVec, Index] = unique(posAngleVec, 'stable');
    posCurrVec = dataRaw.FiltActiveCurrent(dataRaw.VelocityCommand>0);
    posCurrVec = posCurrVec(Index);

    posCurrForTest = interp1(posAngleVec, posCurrVec, theta_vec, 'spline')';
    
    negAngleVec = dataRaw.Position(dataRaw.VelocityCommand<0);
    [negAngleVec, Index] = unique(negAngleVec, 'stable');  
    negCurrVec = dataRaw.FiltActiveCurrent(dataRaw.VelocityCommand<0);
    negCurrVec = negCurrVec(Index);
    negCurrForTest = interp1(negAngleVec, negCurrVec, theta_vec, 'spline')';
    
    eval([basicNames{i} '_mod.Position = ' 'theta_vec' ';']);
    eval([basicNames{i} '_mod.NegCurr = ' 'negCurrForTest' ';']);
    eval([basicNames{i} '_mod.PosCurr = ' 'posCurrForTest' ';']);
    eval([basicNames{i} '_mod.Description = char(basicNames{i})' ';']);

    % Step5 - get fit function based on both negative and positive motion point
    % - fitting line
    
    idx_forFit = find(dataRaw.Position > -1*SINGLE_SIDE_ANGLE_SPAN & dataRaw.Position < SINGLE_SIDE_ANGLE_SPAN);
    [fitFunc, ~] = fit( dataRaw.Position(idx_forFit) , dataRaw.FiltActiveCurrent(idx_forFit),  'poly1');

    eval([basicNames{i} '_mod.Fit = fitFunc' ';'])
    
    % Step Final - Update all TimeTables
    eval([basicNames{i} '=dataRaw' ';']); % dataRaw --> i_datatime for updating

end