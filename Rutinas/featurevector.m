function feat = featurevector(audio, fsaudio)
%FEATUREVECTOR  Extrae 5 características medias de un audio
%  [centroide, planitud, rolloff85, banda600-1200Hz, STE]
%
%  audio   : vector (mono o estéreo)
%  fsaudio : frecuencia de muestreo

    % --- parámetros de análisis ---
    N = 1024;                % tamaño de ventana
    overlap = 100;           % solape en muestras

    % Asegurar mono en columna
    if size(audio,2) > 1
        audio = mean(audio, 2);
    end
    audio = audio(:);

    % 1) Centroide espectral
    sc = spectralCentroid(audio, fsaudio, ...
        'Window', rectwin(N), ...
        'OverlapLength', overlap);

    % 2) Flujo espectral
    sflux = spectralFlux(audio, fsaudio, ...
        'Window', rectwin(N), ...
        'OverlapLength', overlap);

    % 3) Planitud espectral
    sflat = spectralFlatness(audio, fsaudio, ...
        'Window', rectwin(N), ...
        'OverlapLength', overlap);

    % 4) Rolloff al 85% (implementación propia para evitar problemas de 'Cutoff')
    sroll = mySpectralRolloff(audio, fsaudio, N, overlap, 0.85);

    % 5) Potencia en banda 600–1200 Hz (vía pwelch)
    [Pxx, f] = pwelch(audio, rectwin(2048), [], [], fsaudio);
    bp = bandpower(Pxx, f, [600 1200], 'psd');

    % 6) Energía de corta duración (implementación propia)
    ste = myShortTimeEnergy(audio, N, overlap);

    % Salida: medias de cada rasgo (fila 1x5)
    feat = [mean(sc), mean(sflat), mean(sroll), bp, mean(ste)];
end

% ---------- helpers ----------

function r = mySpectralRolloff(x, fs, N, overlap, p)
% Rolloff por frame: frecuencia mínima cuyo espectro acumulado
% supera p (0–1) de la energía total del frame.
    w = rectwin(N);
    X = buffer(x, N, overlap, 'nodelay');
    X = X .* w;
    S = abs(fft(X, N, 1)).^2;          % potencia
    S = S(1:floor(N/2)+1, :);          % mitad positiva

    cumE = cumsum(S, 1);
    totE = cumE(end, :);
    thr  = p .* totE;
    idx = arrayfun(@(k) find(cumE(:,k) >= thr(k), 1, 'first'), 1:size(S,2));
    r = ((idx-1) * (fs/N)).';          % Hz por frame (columna)
end

function e = myShortTimeEnergy(x, N, overlap)
% Energía por frame (con ventana rectangular)
    X = buffer(x, N, overlap, 'nodelay');
    e = sum(X.^2, 1).';                % columna
end
