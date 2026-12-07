clc;
nSym = 1;
nFFT = 2048;
txtd = zeros(nFFT*nSym, 8);
scs = [1 5 10 20]; % This vector should be nSym long

figure(1); clf;


for iSym = 1:nSym
    if iSym >= 2
        %continue;
    end
    txfd = zeros(nFFT, 1);
    txfd(nFFT/2 + 1 + scs(iSym)) = 1+0j;
    txfd = fftshift(txfd);
    
    % Transmit on channel 2
    txtd((iSym-1)*nFFT + 1 : iSym*nFFT, 2) =  ifft(txfd);
end

txtd = 30000 * txtd / max(abs(txtd(:, 2)));
sdr0.send(txtd);



rxtd = sdr0.recv(nFFT*nSym*4, nFFT*nSym*10, 10, 1);
a = rxtd(:, 2, 8);
figure(1); plot(real(a))