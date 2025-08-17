Ts = 0.01;                     
t = 0:Ts:1;     

x = 4*cos(2*pi*t);              

% CALL FUNCTIONS FOR L=7
L1 = 7;                             
[d1, y1, e1] = ASK2(x, L1);           
z1 = ASK3(y1, L1);   

% CALL FUNCTIONS FOR L=8
L2 = 8;                              
[d2, y2, e2] = ASK2(x, L2);          
z2 = ASK3(y2, L2);   

figure;

% PLOTS FOR L7
subplot(2, 3, 1);
plot(t, x, 'b', t, y1, 'r');
title('Original/Quantized Signal/Values');
legend('Original Signal', 'Quantized Values');

subplot(2, 3, 2);
plot(linspace(t(1), t(end), length(z1)), z1); % ADJUST SIZE TO AVOID MATLAB ERRORS (?)
title('Encoded Signal (L7)'); % VALUES OR PLOT???


subplot(2, 3, 3);
plot(t, e1);
title('Quantization Error (L7)');


% PLOTS FOR L8
subplot(2, 3, 4);
plot(t, x, 'b', t, y2, 'r');
title('Original/Quantized Signal/Values');
legend('Original Signal', 'Quantized Values');

subplot(2, 3, 5);
plot(linspace(t(1), t(end), length(z2)), z2);
title('Encoded Signal (L8)');

subplot(2, 3, 6);
plot(t, e2);
title('Quantization Error (L8)');