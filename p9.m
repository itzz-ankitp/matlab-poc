close all;
clear all;
clc;
b=[1 0 1 0 1 0 1 0];
ln=length(b);
for i=1:ln
    if b(i)==0
        b(i)=-1;
    end
end
k=1;
for i=1:ln
    for j=1:8
        bb(k)=b(i);
        k=k+1;
    end
end
len=length(bb);
pr_sig=round(rand(1,len));
for i=1:len
    if pr_sig(i)==0
        pr_sig(i)=-1;
    end
end
bbs=bb.*pr_sig;
dsss=[];
t=0:0.1/10:2*pi;
c1=cos(t);
c2=cos(t+pi);
for k=1:len
    if bbs(k)==-1
        dsss=[dsss c1];
    else
        dsss=[dsss c2];
    end
end
subplot(3,1,1);
stairs(bb,'LineWidth',1);
axis([0 len -2 3]);
xlabel('Time');
ylabel('Amplitude');
title('b(t)');
subplot(3,1,2);
stairs(pr_sig,'LineWidth',1);
axis([0 len -2 3]);
xlabel('Time');
ylabel('Amplitude');
title('pr_ sig');
subplot(3,1,3);
stairs(dsss,'LineWidth',1);
xlabel('Time');
ylabel('Amplitude');
title('dsss');
