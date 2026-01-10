L=[0:0.01:0.9999];


II = zeros(size(L));
for k = 1:length(L)
    ff = @(x) ((cos(2*pi*L(k).*cos(x)) - cos(2*pi*L(k))).^2) ./ (sin(x) *(1 - cos(L(k)*2*pi)).^2);
    II(k) = integral(ff, 0, pi);
end
DD = 2 ./ II;
disp(DD(26))
plot(L, DD)