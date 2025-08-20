function new_sample (Test, n_Test, f_Test, t, g) 
    
    texto= """%.30s"" es:\t\t %s\n";
    e = "ERROR: El 'grupo' esta fuera de rango.";
    
    for i=1:n_Test
        sample = featurevector(Test(i).file, Test(i).fs);
        a = classify(sample, t, g);

        if a == 1 
            fprintf(1, texto, f_Test(i).name, "LLUVIA");
        elseif a == 2
            fprintf(1, texto, f_Test(i).name, "GRANIZO");
        elseif a == 0
            fprintf(1, texto, f_Test(i).name, "RUIDO");
        else
            disp(e);
        end
    end
    
    t_computacion(toc);
    
end