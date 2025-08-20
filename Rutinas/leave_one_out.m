function leave_one_out (Lluvia, n_Lluvia, f_Lluvia, Granizo, n_Granizo, f_Granizo, Ruido, n_Ruido, f_Ruido, tr, gr)
    % Audio con el que quieres hacer la prueba
    
    select1 = 'Elija audio a identificar: \nLluvia (1) | Granizo (2) | Ruido (3)\n';
    select2 = 'Seleccione audio de la lista de arriba: ';
    error = '\nERROR: valor seleccionado incorrecto.';
    total = n_Lluvia + n_Granizo + n_Ruido;
    sample = [];
    
    c = input (select1);
    if c ~= 1 && c ~= 2 && c ~= 3
        disp(error);
        return
    end
    
    clear i;
    
    % Lluvia
    if c == 1
        % Imprimo lista por pantalla
        for i=1:n_Lluvia
            fprintf(1,"(" + i + ") " + f_Lluvia(i).name + "\n");
        end
        i = input (select2);
        if i < 1 || i > n_Lluvia
            disp(error);
            return;
        else
            tic;
            sample = featurevector(Lluvia(i).file, Lluvia(i).fs);
        end
        
    % Granizo
    elseif c == 2
        % Imprimo lista por pantalla
        for i=1:n_Granizo
            fprintf(1,"(" + i + ") " + f_Granizo(i).name + "\n");
        end
        i = input (select2);
        if i < 1 || i > n_Granizo
            fprintf(1, error);
            return;
        else
            tic;
            sample = featurevector(Granizo(i).file, Granizo(i).fs);
        end
        
    % Ruido
    elseif c == 3
        % Imprimo lista por pantalla
        for i=1:n_Ruido
            fprintf(1,"(" + i + ") " + f_Ruido(i).name + "\n");
        end
        i = input (select2);
        if i < 1 || i > n_Ruido
            disp(error);
            return;
        else
            tic;
            sample = featurevector(Ruido(i).file, Ruido(i).fs);
        end
    end

    % Quita 'sample' de la matriz 'train'
    for i=1:total-1
        if isequal(sample,tr(i,:)) == true
            tr (i,:)= [];
            gr (i) = [];
        end
    end
    
    interpreta (classify(sample,tr,gr));
    t_computacion(toc);
    
end