mu = 1.0;
sigma = 0.5;
v = randvar_new(TODO);
randvar_getlog(v); 
values = randvar_getvalue(v); 
disp(values)
n = 1000;
for i=1:n
    values(i) = randvar_getvalue(v);
end
moyenne=TODO
ecarttype=TODO
randvar_destroy(v);
