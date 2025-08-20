function autotest (Lluvia, n_Lluvia, f_Lluvia, Granizo, n_Granizo, f_Granizo, Ruido, n_Ruido, f_Ruido, train1, gr1)
    total = n_Lluvia + n_Granizo + n_Ruido;
    errores = 0;
    w = "\nAtencion: ""%s"" no se reconoce como %s.";
    train2 = train1;
    gr2 = gr1;
    
    % Contadores para recorrer
    j_l = 1;
    j_g = 1;
    j_r = 1;
    
    ma = "\n\n· Numero total de aciertos: \t%d";
    me = "\n· Numero total de errores: \t\t%d";
    pe = "\n· Porcentaje de exito del: \t\t%.1f %%\n";
    
    fprintf(1, "\n[Calculando...]\n");
    
    for i=1:total
        
        if i >= 1 && i <= n_Lluvia % estamos en Lluvia
            sample = featurevector(Lluvia(j_l).file, Lluvia(j_l).fs);
            j_l = j_l + 1;
            fprintf(1, '.');
        elseif i > n_Lluvia  && i <= n_Lluvia + n_Granizo % estamos en Granizo
            sample = featurevector(Granizo(j_g).file, Granizo(j_g).fs);
            j_g = j_g + 1;
            fprintf(1, '.');
        elseif i > n_Lluvia + n_Granizo  && i <= total % estamos en Ruido
            sample = featurevector(Ruido(j_r).file, Ruido(j_r).fs);
            j_r = j_r + 1;
            fprintf(1, '.');
        end
        
        % Quita el 'sample' de la matriz 'train'
        for k=1:total-1
            if isequal(sample,train2(k,:)) == true
                train2 (k,:)= [];
                gr2 (k) = [];
            end
        end
        
        % Analiza si ha habido error
        if j_l <= n_Lluvia
            if classify(sample,train2,gr2) ~= 1
                errores = errores + 1;  
                fprintf (1, w, f_Lluvia(j_l).name, "lluvia");
            end
        elseif j_g <= n_Granizo
            if classify(sample,train2,gr2) ~= 2
                errores = errores + 1; 
                fprintf (1, w, f_Granizo(j_g).name, "granizo");
            end
        elseif j_r <= n_Ruido
            if classify(sample,train2,gr2) ~= 0
                errores = errores + 1;  
                fprintf (1, w, f_Ruido(j_r).name, "ruido");
            end
        end
        
        train2 = train1;
        gr2 = gr1;
    
    end
    
    fprintf(1, ma, total - errores);
    fprintf(1, me, errores);
    fprintf(1, pe, (total - errores)/total*100);
    t_computacion(toc);

end