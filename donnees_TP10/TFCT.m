function Y = TFCT(y, N, D, fenetre)
    decoupe = buffer(y,N,N-D,"nodelay");
    if fenetre == 'hann'
        decoupe_f = decoupe.*hann(N);
    end
    Yfull = fft(decoupe_f);
    Y = Yfull(1:(N/2)+1,:);
end