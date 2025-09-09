function cal3(signalname, type, fault)

    show_plots = true;  
    save_plots = true; 

    baseFolders = {'Temp/with_fault/', 'Temp/without_fault/'};
    resultFolders = {'Results/with_fault', 'Results/without_fault'};    
    
    matFiles = { 'HVDC_Thy_Data.mat', 'HVDC_JFO_Data.mat', 'HVDC_SSO_Data.mat', ...
                 'HVDC_CFPM_Data.mat', 'HVDC_Data.mat', 'HVDC_INV_Data.mat', 'HVDC_P_Data.mat' };
    
    signalname = char(signalname); 
    if ~ismember(type, {'Rectifier', 'Inverter'})
        error('Type must be either "Rectifier" or "Inverter".');
    end
    if ~ismember(fault, {'fault', 'without_fault'})
        error('Fault must be either "fault" or "without_fault".');
    end
    
    if strcmp(type, 'Rectifier')
        if strcmp(fault, 'fault')
            A = load("Temp/with_fault/HVDC_Data.mat");
            B = load("Temp/with_fault/HVDC_JFO_Data.mat");
            C = load("Temp/with_fault/HVDC_SSO_Data.mat");
            D = load("Temp/with_fault/HVDC_CFPM_Data.mat");
            E = load("Temp/with_fault/HVDC_Data.mat");
            F = load("Temp/with_fault/HVDC_INV_Data.mat");
            G = load("Temp/with_fault/HVDC_P_Data.mat");
        else
            A = load("Temp/without_fault/HVDC_Data.mat");
            B = load("Temp/without_fault/HVDC_JFO_Data.mat");
            C = load("Temp/without_fault/HVDC_SSO_Data.mat");
            D = load("Temp/without_fault/HVDC_CFPM_Data.mat");
            E = load("Temp/without_fault/HVDC_Data.mat");
            F = load("Temp/without_fault/HVDC_INV_Data.mat");
            G = load("Temp/without_fault/HVDC_P_Data.mat");
        end
        
        A = A.HVDC_Data.Rectifier.(signalname);
        B = B.HVDC_JFO_Data.Rectifier.(signalname);
        C = C.HVDC_SSO_Data.Rectifier.(signalname);
        D = D.HVDC_CFPM_Data.Rectifier.(signalname);
        E = E.HVDC_Data.Rectifier.(signalname);
        F = F.HVDC_INV_Data.Rectifier.(signalname);
        G = G.HVDC_P_Data.Rectifier.(signalname);
        
        legends = ["HVDC Thyristor", "HVDC JFO", "HVDC SSO", "HVDC CFPM", "HVDC", "HVDC INV", "Proposed model"];
        
    elseif strcmp(type, 'Inverter')
        if strcmp(fault, 'fault')
            A = load("Temp/with_fault/HVDC_Data.mat");
            B = load("Temp/with_fault/HVDC_JFO_Data.mat");
            C = load("Temp/with_fault/HVDC_SSO_Data.mat");
            D = load("Temp/with_fault/HVDC_CFPM_Data.mat");
            E = load("Temp/with_fault/HVDC_Data.mat");
            F = load("Temp/with_fault/HVDC_INV_Data.mat");
            G = load("Temp/with_fault/HVDC_P_Data.mat");
        else
            A = load("Temp/without_fault/HVDC_Data.mat");
            B = load("Temp/without_fault/HVDC_JFO_Data.mat");
            C = load("Temp/without_fault/HVDC_SSO_Data.mat");
            D = load("Temp/without_fault/HVDC_CFPM_Data.mat");
            E = load("Temp/without_fault/HVDC_Data.mat");
            F = load("Temp/without_fault/HVDC_INV_Data.mat");
            G = load("Temp/without_fault/HVDC_P_Data.mat");
        end
        
        A = A.HVDC_Data.Inverter.(signalname);
        B = B.HVDC_JFO_Data.Inverter.(signalname);
        C = C.HVDC_SSO_Data.Inverter.(signalname);
        D = D.HVDC_CFPM_Data.Inverter.(signalname);
        E = E.HVDC_Data.Inverter.(signalname);
        F = F.HVDC_INV_Data.Inverter.(signalname);
        G = G.HVDC_P_Data.Inverter.(signalname);
        
        legends = ["HVDC Thyristor", "HVDC JFO", "HVDC SSO", "HVDC CFPM", "HVDC", "HVDC INV", "Proposed model"];
    end
    
    % Create result folder with signal name
    resultPath = fullfile(resultFolders{strcmp(fault, 'fault') + 1}, signalname);
    if save_plots
        if ~exist(resultPath, 'dir')
            mkdir(resultPath);
        end
    end

    % Initialize combined data
    % combinedData = [];
% 
    % Plotting logic
    figure('Visible', 'on');
    subplot(3, 1, 1);
    plot(A); title(legends(1)); xlabel("Time"); ylabel(char(signalname)); xlim([0 1]); grid on;
    subplot(3, 1, 2);
    plot(B); title(legends(2)); xlabel("Time"); ylabel(char(signalname)); xlim([0 1]); grid on;
    subplot(3, 1, 3);
    plot(C); title(legends(3)); xlabel("Time"); ylabel(char(signalname)); xlim([0 1]); grid on;
    if save_plots
        saveas(gcf, fullfile(resultPath, [signalname '1.png']));
        % data = [extractData(A), extractData(B), extractData(C)];
        % combinedData = [combinedData, data];
    end

    figure('Visible', 'on');
    subplot(2, 1, 1);
    plot(D); title(legends(4)); xlabel("Time"); ylabel(char(signalname)); xlim([0 1]); grid on;
    subplot(2, 1, 2);
    plot(E); title(legends(5)); xlabel("Time"); ylabel(char(signalname)); xlim([0 1]); grid on;
    if save_plots
        saveas(gcf, fullfile(resultPath, [signalname '2.png']));
        % data = [extractData(D), extractData(E)];
        % combinedData = [combinedData, data];
    end

    figure('Visible', 'on');
    subplot(2, 1, 1);
    plot(F); title(legends(6)); xlabel("Time"); ylabel(char(signalname)); xlim([0 1]); grid on;
    subplot(2, 1, 2);
    plot(G); title(legends(7)); xlabel("Time"); ylabel(char(signalname)); xlim([0 1]); grid on;

    if save_plots
        saveas(gcf, fullfile(resultPath, [signalname '3.png']));

        % Final CSV Handling Block (corrected only this part)

        % Ensure all signals are column vectors
        A = A(:); B = B(:); C = C(:); D = D(:); E = E(:); F = F(:); G = G(:);
        combinedData = [A'; B'; C'; D'; E'; F'; G'];  % 7 x 100001

        % Create table with valid variable names
        validNames = matlab.lang.makeValidName(legends);
        combinedDataTable = array2table(combinedData, 'RowNames', validNames);  % Transposed manually

        % Define new path: Temp/<fault>/<type>/<signalname>/
        csvPath = fullfile("Temp", fault, type, signalname);
        if ~exist(csvPath, 'dir')
            mkdir(csvPath);
        end

        % Save CSV (row-wise data)
        writetable(combinedDataTable, fullfile(csvPath, [signalname '_combined.csv']), 'WriteRowNames', true);
    end

    if ~show_plots
        close(gcf);
    end
end

function dataOut = extractData(inputData)
    if isa(inputData, 'timeseries')
        dataOut = inputData.Data;
    else
        dataOut = inputData;
    end
    if ~isreal(dataOut)
        dataOut = [real(dataOut), imag(dataOut)];
    end
end
