n = 10;
x = rand(1, n) * 100;
y = rand(1, n) * 100;
sira = 1:n;
en_iyi_sira = sira;
en_kisa_mesafe = inf;
figure('Name', 'Optimizasyon: En Kisa Yol');
for i = 1:1000
    test_sirasi = randperm(n);
    toplam_mesafe = 0;
    for j = 1:(n-1)
        d = sqrt((x(test_sirasi(j+1))-x(test_sirasi(j)))^2 + (y(test_sirasi(j+1))-y(test_sirasi(j)))^2);
        toplam_mesafe = toplam_mesafe + d;
    end
    if toplam_mesafe < en_kisa_mesafe
        en_kisa_mesafe = toplam_mesafe;
        en_iyi_sira = test_sirasi;
        clf;
        plot(x(en_iyi_sira), y(en_iyi_sira), 'ro-', 'LineWidth', 2, 'MarkerSize', 8, 'MarkerFaceColor', 'r');
        grid on;
        title(['Deneme: ', num2str(i), ' | En Kisa Mesafe: ', num2str(en_kisa_mesafe)]);
        drawnow;
    end
end
fprintf('Optimizasyon tamamlandi. Bulunan en kisa yol: %.2f birim\n', en_kisa_mesafe);