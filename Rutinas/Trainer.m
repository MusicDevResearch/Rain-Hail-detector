%% Train
total = n_Lluvia + n_Granizo + n_Ruido;
train = zeros(total, 5);
group = [];

% Recorro Lluvia, Granizo y Ruido
for i=1:n_Lluvia
    train(i,:) = featurevector(Lluvia(i).file, Lluvia(i).fs);
    group (i) = 1; % Lluvia es grupo 1
    fprintf(1, "-");
end

% 'c' se usa para almacenar valores en 'group'
c = n_Lluvia; 

for i=1:n_Granizo
    train(i + c, :) = featurevector(Granizo(i).file, Granizo(i).fs);
    group (i + c) = 2; % Granizo es grupo 2
    fprintf(1, "-");
end

c = n_Lluvia + n_Granizo;

for i=1:n_Ruido
    train(i + c,:) = featurevector(Ruido(i).file, Ruido(i).fs);
    group (i + c) = 0; % Ruido es grupo 0
    fprintf(1, "-");
end

fprintf(1, "\n");
clear c;
clear i;


% --- Elegir entre: NEW SAMPLE, LEAVE-ONE-OUT o AUTO-TEST ---
s1 = '\n# Seleccione una opcion:\n';
s2 = '\n        NEW SAMPLES (1) | LEAVE ONE OUT (2) | AUTO-TEST (3) | EXIT (0)\n\n';
error = "\nERROR: valor seleccionado incorrecto.\n"; 
x = 1;

while x ~= 0
    x = input (strcat(s1, s2));

    if x == 1
        tic;
        new_sample (Test, n_Test, f_Test, train, group); 
    
    elseif x == 2
        leave_one_out(Lluvia, n_Lluvia, f_Lluvia, Granizo, n_Granizo, f_Granizo, Ruido, n_Ruido, f_Ruido, train, group);

    elseif x == 3
        tic;
        autotest(Lluvia, n_Lluvia, f_Lluvia, Granizo, n_Granizo, f_Granizo, Ruido, n_Ruido, f_Ruido, train, group);
    
    elseif x == 0
        disp("");
        break
    else
        fprintf(1, error);
    end

end




