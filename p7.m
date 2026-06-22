close all;
clear all;
clc;
n=[1 0 1 0];
nn=zeros(1,length(n));
for m=1:length(n)
    if n(m)==0
        nn(m)=-1;
    else
        nn(m)=1;
    end
end
i=1;
t=0:0.01:length(n);
y=zeros(1,length(t));
for j=1:length(t)
    if t(j)<=i
        y(j)=nn(i);
    else
        i=i+1;
    end
end
subplot(2,1,1);
plot(t,y);
xlabel('Time');
ylabel('Amplitude');
title('NRZ Waveform');
i=1;
a=0;
b=0.5;
t=0:0.01:length(n);
y=zeros(1,length(t));
for j=1:length(t)
    if t(j)>=a&&t(j)<=b
        y(j)=nn(i);
    elseif t(j)>=b&&t(j)<=i
        y(j)=0;
    else
        i=i+1;
        a=a+1;
        b=b+1;
    end
end
subplot(2,1,2);
plot(t,y);
xlabel('Time');
ylabel('Amplitude');
title('RZ Waveform');