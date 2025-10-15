

    figure('Position',[0 0 1200 800])
    
    
    for i = 1:numel(basicNames)
        
        eval([ 'Struct_mod =' basicNames{i} '_mod' ';'])
        eval([ 'Struct =' basicNames{i} ';'])
        
        title_string = [commonFileName '-' Struct_mod.Description];     
        
        subplot(str2num(['32' num2str(i)]))
        plot(Struct.Position, Struct.FiltActiveCurrent, 'b--', 'DisplayName', 'FiltData'), hold on;
        plot(Struct.Position, Struct.ActiveCurrent, 'b-', 'DisplayName', 'rawData');
        plot(Struct_mod.Position, Struct_mod.PosCurr, 'g--', 'LineWidth', 2 ,'DisplayName', 'pos');
        plot(Struct_mod.Position, Struct_mod.NegCurr, 'r--', 'LineWidth', 2 ,'DisplayName', 'neg');
        plot(Struct_mod.Position, Struct_mod.Fit(Struct_mod.Position), 'k', 'LineWidth', 2 ,'DisplayName', 'fit')
        
        set(gca, 'Fontsize', 12)
        grid minor
        legend;
        
        title(title_string, 'Interpreter', 'none')
        xlim([-SINGLE_SIDE_ANGLE_SPAN SINGLE_SIDE_ANGLE_SPAN])
        
    end
    
    savefig(gcf, fullfile(pathName, commonFileName))
