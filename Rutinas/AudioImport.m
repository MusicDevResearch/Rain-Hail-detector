%% Importa archivos de 'Lluvia', 'Granizo', 'Ruido' y 'Test'

% --- LLUVIA ---

% Numero de archivos de LLUVIA
n_Lluvia = length (dir ('Soundbank/Lluvia/*.wav')); 
f_Lluvia = dir ('Soundbank/Lluvia/*.wav');

Lluvia = struct('file',[], 'fs', []);

for i = 1 : n_Lluvia
    [archivo,freq_m]=audioread(strcat('Soundbank/Lluvia/',f_Lluvia(i).name));
    archivo=archivo(floor(length(archivo)/2):end,:);
    archivo=archivo(1:(5*freq_m),1);
    archivo=archivo/max(archivo);
    
    Lluvia(i).file = archivo;
    Lluvia(i).fs = freq_m;
    
    fprintf(1, "-");
end



% --- GRANIZO ---
 
% Numero de archivos de GRANIZO
n_Granizo = length (dir ('Soundbank/Granizo/*.wav')); 
f_Granizo = dir ('Soundbank/Granizo/*.wav');

Granizo = struct('file',[], 'fs', []);

for i = 1 : n_Granizo
    [archivo,freq_m]=audioread(strcat('Soundbank/Granizo/',f_Granizo(i).name));
    archivo=archivo(floor(length(archivo)/2):end,:);
    archivo=archivo(1:(5*freq_m),1);
    archivo=archivo/max(archivo);
    
    Granizo(i).file = archivo;
    Granizo(i).fs = freq_m;
    
    fprintf(1, "-");
end



% --- RUIDO COLORES ---
 
% Numero de archivos de RUIDO
n_Ruido = length (dir ('Soundbank/Ruido/*.wav')); 
f_Ruido = dir ('Soundbank/Ruido/*.wav');

Ruido = struct('file',[], 'fs', []);

for i = 1 : n_Ruido
    [archivo,freq_m]=audioread(strcat('Soundbank/Ruido/',f_Ruido(i).name));
    archivo=archivo(floor(length(archivo)/2):end,:);
    archivo=archivo(1:(5*freq_m),1);
    archivo=archivo/max(archivo);
    
    Ruido(i).file = archivo;
    Ruido(i).fs = freq_m;
    
    fprintf(1, "-");
end



% --- TEST ---

% Numero de archivos de TEST
n_Test = length (dir ('Soundbank/Test/*.wav')); 
f_Test = dir ('Soundbank/Test/*.wav');

Test = struct('file',[], 'fs', []);

for i = 1 : n_Test
    [archivo,freq_m]=audioread(strcat('Soundbank/Test/',f_Test(i).name));
    archivo=archivo(floor(length(archivo)/2):end,:);
    archivo=archivo(1:(5*freq_m),1);
    archivo=archivo/max(archivo);
    
    Test(i).file = archivo;
    Test(i).fs = freq_m;
    
    fprintf(1, "-");
end


clear archivo;
clear freq_m;
clear i;

fprintf(1, "\n");

% % sound(Granizo(1).file, Granizo(1).fs)
% % pause(5)
