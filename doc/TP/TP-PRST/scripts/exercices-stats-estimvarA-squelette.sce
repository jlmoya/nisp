mu=5;
Nsample=10;
n=2;
[M,V] = distfun_expstat(TODO);
Nsample=10000;
mprintf("Variable Exponentielle (mu=%f)\n",mu);
for n=[2 4 8 16]
    mprintf("n=%d\n",n);
    mprintf("E(Sn)=%f\n",V);
    for i=1:5
        X=distfun_exprnd(TODO);
        Sn=variance(TODO);
        mprintf("#%d, Mean(Sn)=%f\n",.. 
        i, mean(Sn));
    end
end
