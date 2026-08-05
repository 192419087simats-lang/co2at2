%=========================================================
% Experiment 15
% AR Model-Based Parametric Spectral Estimation
%=========================================================

clc;
clear;
close all;

%% Sampling Parameters
Fs = 5000;          % Sampling Frequency
N = 2048;           % More samples for better resolution
t = (0:N-1)/Fs;

%% Generate Signal
f1 = 500;           % Frequency 1
f2 = 700;           % Frequency 2

x = sin(2*pi*f1*t) + 0.8*sin(2*pi*f2*t);

%% Add Noise
rng(1);             % Same output every run
x = x + 0.15*randn(size(x));

%% AR Orders
orders = [4 8 12];

figure('Color','w');

for k = 1:length(orders)

    p = orders(k);

    %% Estimate AR coefficients
    [a,e] = aryule(x,p);

    %% AR Spectrum
    [H,f] = freqz(sqrt(e),a,4096,Fs);
    P = 20*log10(abs(H));

    %% Plot
    subplot(3,1,k)
    plot(f,P,'b','LineWidth',2)
    hold on
    grid on

    % Expected frequencies
    xline(500,'--r','500 Hz','LabelVerticalAlignment','middle',...
        'FontWeight','bold');
    xline(700,'--g','700 Hz','LabelVerticalAlignment','middle',...
        'FontWeight','bold');

    xlabel('Frequency (Hz)','FontWeight','bold')
    ylabel('Magnitude (dB)','FontWeight','bold')
    title(['AR Spectrum (Order = ',num2str(p),')'],'FontWeight','bold')

    xlim([0 1200])
    ylim([min(P)-2 max(P)+2])

    legend('AR Spectrum','500 Hz','700 Hz','Location','best')
end

sgtitle('AR Model-Based Parametric Spectral Estimation','FontWeight','bold','FontSize',14)