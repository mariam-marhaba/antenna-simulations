theta=[0:0.01:pi];
llampda=[0.1 ,0.25 ,0.5 ,0.625 ,0.75 ,0.9999];

figure
pax = polaraxes;
hold(pax, 'on')

for k = 1:length(llampda)
    F= ( cos(2*pi*llampda(k)*cos(theta)) - cos(2*pi*llampda(k)) ) ./ ( sin(theta) );
    F(theta == 0) = 0;
    F = F / max(abs(F));
    polarplot(pax,theta,F);
end