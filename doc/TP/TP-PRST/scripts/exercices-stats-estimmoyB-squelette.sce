mu=12;
Nsample=1000;
[M,V]=distfun_expstat(TODO);
x=linspace(0,100,100);
scf();
//
n=1;
X = distfun_exprnd(TODO);
Mn=mean(TODO);
subplot(2,2,1);
histplot(TODO)
y=distfun_normpdf(TODO);
plot(x,y,"r-");
xtitle("Sample Mean - n=1","M","Frequency");
legend(["Data","Normal PDF"]);
//
n=2;
subplot(2,2,2);
TODO
//
n=4;
subplot(2,2,3);
TODO
//
n=8;
subplot(2,2,4);
TODO
