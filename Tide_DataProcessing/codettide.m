clear all
close all

load water_level.mat % water level
load time.mat % time in datenum format

% generating constituents using measured wl

ConBH=t_tide(water_level,'interval',0.1,'start_time',736969)


% predicting wl using above costituents 

yout=t_predic(time,ConBH)

% comparison of measured and predicted tide
figure
subplot(3,1,1)
plot(time,water_level,'b',LineWidth=1.2)
hold on
plot(time,yout,'r',LineWidth=1.2)
xlabel('time')
ylabel('water level (m)')
legend('Measured tide','predicted tide')