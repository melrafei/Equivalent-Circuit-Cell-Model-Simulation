fun = @sin;
x1 = 0;
x2 = 2*pi;
min = fminbnd(fun,x1,x2)

x = x1 : 0.1 : x2
y = sin(x)
plot(x,y)
xline(min, 'r--', 'LineWidth', 2)  % Red dashed vertical line
