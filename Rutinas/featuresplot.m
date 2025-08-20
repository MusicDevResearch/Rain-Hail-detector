SpectralCentroidLluvia=SpectralCentroid(Lluvia(3).file,1024,100, Lluvia(3).fs);
SpectralCentroidGranizo=SpectralCentroid(Granizo(3).file,1024,100,Lluvia(3).fs);
figure
plot(SpectralCentroidLluvia)
hold on
plot(SpectralCentroidGranizo)
xlim([0 2000])
ylabel('Spectral Centroid');
xlabel('Frame');
title('Spectral Centroid');
legend('Lluvia','Granizo','Location','NorthEast');
set(gca,'Units','normalized','FontUnits','points','FontWeight','normal','FontSize',14,'FontName','Times')
print -depsc spectralcentroid

ShortTimeEnergyLluvia= ShortTimeEnergy(Lluvia(3).file,1024,100);
ShortTimeEnergyGranizo= ShortTimeEnergy(Granizo(3).file,1024,100);
figure
plot(ShortTimeEnergyLluvia)
hold on
plot(ShortTimeEnergyGranizo)
xlim([0 2000])
ylabel('Energy (J)');
xlabel('Frame');
title('Short Time Energy');
legend('Lluvia','Granizo','Location','NorthEast');
set(gca,'Units','normalized','FontUnits','points','FontWeight','normal','FontSize',14,'FontName','Times')
print -depsc shorttimeenergy

SpectralFluxLluvia=SpectralFlux(Lluvia(3).file,1024,100,Lluvia(3).fs);
SpectralFluxGranizo=SpectralFlux(Granizo(3).file,1024,100,Granizo(3).fs);
figure
plot(SpectralFluxLluvia)
hold on
plot(SpectralFluxGranizo)
xlim([0 2000])
ylabel('Spectral Flux');
xlabel('Frame');
title('Spectral Flux');
legend('Lluvia','Granizo','Location','NorthEast');
set(gca,'Units','normalized','FontUnits','points','FontWeight','normal','FontSize',14,'FontName','Times')
print -depsc spectralflux

SpectralRollOffLluvia= SpectralRollOff(Lluvia(3).file,1024,100,0.85,Lluvia(3).fs);
SpectralRollOffGranizo= SpectralRollOff(Granizo(3).file,1024,100,0.85,Granizo(3).fs);
figure
plot(SpectralRollOffLluvia)
hold on
plot(SpectralRollOffGranizo)
xlim([0 2000])
ylabel('Spectral Roll-Off');
xlabel('Frame');
title('Spectral Roll-Off');
legend('Lluvia','Granizo','Location','NorthEast');
set(gca,'Units','normalized','FontUnits','points','FontWeight','normal','FontSize',14,'FontName','Times')
print -depsc spectralrolloff


