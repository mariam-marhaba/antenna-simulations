theta=[0:0.01:pi];
N=[2,4,6,8,10,12,14,16,18,20];
dlampda=[0.1,0.2,0.3,0.4,0.5,0.75,1,1.5,2];
%Faf=sin((N./2) .* pi* cos(theta)) ./ (N.*sin(0.5*pi*cos(theta)))
theta_full = [theta, theta+pi];

for k = 1:length(N)
    F=sin((N(k)./2) * pi* cos(theta)) ./ (N(k).*sin(0.5*pi*cos(theta)));
    F(theta == 0) = 0;
    F = F / max(abs(F));
    F_full = [F, F];
    subplot(3, 4, k);
    polarplot(theta_full, abs(F_full), 'LineWidth', 1.2);
    %title(sprintf('λ/Λ = %.4f', L));
    rlim([0 1]);
end



for k = 1:length(N)
    F=sin(4 *2* pi* dlampda(k)* cos(theta)) ./ (8.*sin(0.5*2* pi* dlampda(k)*cos(theta)));
    F(theta == 0) = 0;
    F = F / max(abs(F));
    F_full = [F, F];
    subplot(3, 4, k);
    polarplot(theta_full, abs(F_full), 'LineWidth', 1.2);
    %title(sprintf('λ/Λ = %.4f', L));
    rlim([0 1]);
end
