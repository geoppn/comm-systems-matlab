fs = 2000;          
t = 0:1/fs:2;  

% erotima A
fm = 0.5;  
m = cos(2*pi*fm*t);

fc = 40;  
c = cos(2*pi*fc*t);

u = m .* c;

figure;

subplot(3, 1, 1);
plot(t, m);
title('Information Signal');

subplot(3, 1, 2);
plot(t, c);
title('Carrier Signal');

subplot(3, 1, 3);
plot(t, u);
title('Modulated Signal');

% erotima B

M = abs(fftshift(fft(m)));
U = abs(fftshift(fft(c)));
C = abs(fftshift(fft(u)));

f_axis = (-fs/2):(fs/length(t)):(fs/2)-(fs/length(t));

figure;

subplot(3, 1, 1);
plot(f_axis, M, 'k');
title('Information Signal Spectrum');

subplot(3, 1, 2);
plot(f_axis, U, 'k');
title('Carrier Signal Spectrum');

subplot(3, 1, 3);
plot(f_axis, C, 'k');
title('Modulated Signal Spectrum');

% erotima C
rs = u .* c;
rsp = abs(fftshift(fft(rs)));

figure;

subplot(1, 1, 1);
plot(f_axis, rsp, 'k');
title('Received Signal Spectrum');

% erotima D

filter = 20;   
filterS = lowpass(rs, filter, fs);
filterSP = abs(fftshift(fft(filterS)));

figure;

plot(f_axis, filterSP, 'k');
title('Filtered Signal Spectrum');