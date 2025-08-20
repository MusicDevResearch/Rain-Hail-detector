function interpreta (g)
    t= "\n· El audio seleccionado es: %s\n";
    e = "ERROR: El 'grupo' esta fuera de rango.";
    if g == 1 
        fprintf(1, t, "LLUVIA");
    elseif g == 2
        fprintf(1, t, "GRANIZO");
    elseif g == 0
        fprintf(1, t, "RUIDO");
    else
        disp(e);
    end
end