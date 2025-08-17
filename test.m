T = 2.5;
t = -2:0.01:12;
x = mod(t, T) .* ((mod(t, T) >= 0) & (mod(t, T) <= 1)) + exp(-5 * (mod(t, T) - 1)) .* ((1 < mod(t, T)) & (mod(t, T) <= 2.5));
plot(t, x);