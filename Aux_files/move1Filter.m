function [filtfilt_rawInput] = move1Filter(rawInput, Ts)

FILTER_FREQ = 1; % [Hz]
ZETA = sqrt(2)/2;

% Second order LPF
w = FILTER_FREQ*(2*pi);
lpf_2ndOrder = tf(w^2, [1   2*ZETA*w   w^2]);
lpf_2ndOrder_dis = c2d(lpf_2ndOrder, Ts, 'tustin');
[lpf_2ndOrder_dis_num, lpf_2ndOrder_dis_den] = tfdata(lpf_2ndOrder_dis, 'v');

% Running Average Filter
% r_mean_INPUT= filter(ones(1, round(1/Ts/FILTER_FREQ)), round(1/Ts/FILTER_FREQ), rawInput);

% d = designfilt('lowpassiir', ...        % Response type
%     'PassbandFrequency',1.0, ...     % Frequency constraints
%     'StopbandFrequency',2.0, ...
%     'PassbandRipple',1, ...          % Magnitude constraints
%     'StopbandAttenuation',55, ...
%     'DesignMethod','cheby2', ...      % Design method
%     'MatchExactly','passband', ...   % Design method options
%     'SampleRate',1/Ts);               % Sample rate



filtfilt_rawInput = filtfilt(lpf_2ndOrder_dis_num,lpf_2ndOrder_dis_den, rawInput);

% figure,
% plot([rawInput   r_mean_INPUT    filter_INPUT      filtfilt_rawInput]);
end