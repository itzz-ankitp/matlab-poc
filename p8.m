close all;
clear all;
clc;
N=100;
X=2*round(rand(N,1))-1;
X1=X';
a=-5.5:0.01:1.5;
b=-3.5:0.01:3.5;
c=-1.5:0.01:5.5;
for i=1:(N+2-11)
    d=X1(1,i)*sinc(b);
    e=X1(1,i+1)*sinc(b);
    f=X1(1,i+2)*sinc(b);
    hold on, plot(a,f);
    hold on, plot(b,e);
    hold on, plot(c,d);
end
title('Eye Diagram');
xlabel('TIme');
ylabel('Amplitude');
axis([-1 1 -2 2]);