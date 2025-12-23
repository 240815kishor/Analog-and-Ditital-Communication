clc;
clear;
close;
Am = 13;
fm = 5;
Ac = 1;
fc = 50;
ka = 0.7;
fs = 1000;
t = 0:1/fs:0.2;
m = Am * sin(2 * %pi * fm * t);
c = Ac * sin(2 * %pi * fc * t);
am = (Ac + ka * m).* cos(2 * %pi * fc * t);
env = abs(am);
L = 20;
h = ones(1, L)/L;
demod = conv(env, h);
demod = demod(1:length(env));
figure(1);
subplot(4, 1, 1);
plot(t, m);
title('Message signal');
xlabel('Time(s)');
ylabel('Amplittude');
xgrid();
subplot(4, 1, 2);
plot(t, c);
title('Carrier signal');
xlabel('Time(s)');
ylabel('Amplittude');
xgrid();
subplot(4, 1, 3);
plot(t, am);
title('AM Modulation signal');
xlabel('Time(s)');
ylabel('Amplittude');
xgrid();
subplot(4, 1, 4);
plot(t, demod);
title('Demode-ulation signal');
xlabel('Time(s)');
ylabel('Amplittude');
xgrid();
fs = 20000;
T  = 0.2
t  = (0:1/fs:T-1/fs)';
dt = 1/fs;
fc = 500;
fm = 20; 
kf = 100;
m = sin(2*%pi*fm*t);
c = cos(2*%pi*fc*t);
int_m = cumsum(m) * dt;
s_fm = cos(2*%pi*fc*t + 2*%pi*kf*int_m);
analytic = hilbert(s_fm);
phase = atan(imag(analytic), real(analytic));
phase_unwrap = unwrap(phase);
inst_freq = diff(phase_unwrap) / (2*%pi*dt);
inst_freq = [inst_freq; inst_freq($)];
m_rec = (inst_freq - fc) / kf;
cutoff = 100;          
wn = cutoff / (fs/2);
N = 101;
h = wfir("lp", N, [wn 0], "hm", [0 0]);
m_rec_f = filter(h, 1, m_rec);
clf;
subplot(4,1,1)
plot(t, m)
title("Message Signal m(t)")
xlabel("Time (s)")
ylabel("Amplitude")
subplot(4,1,2)
plot(t, c)
title("Carrier Signal c(t)")
xlabel("Time (s)")
ylabel("Amplitude")
subplot(4,1,3)
plot(t, s_fm)
title("FM Modulated Signal(F requency Variation Visible)")
xlabel("Time (s)")
ylabel("Amplitude")
subplot(4,1,4)
plot(t, m, 'r')
plot(t, m_rec_f, 'g')
title("Original vs Demodulated Signal")
legend("Original", "Recovered")
xlabel("Time (s)")
ylabel("Amplitude")
