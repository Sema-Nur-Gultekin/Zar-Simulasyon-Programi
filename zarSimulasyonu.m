clc; clear all;

fprintf('=========================================\n');
fprintf('          ZAR SIMULASYON PROGRAMI        \n');
fprintf('=========================================\n\n');

% --- Kullanicidan giris al ---
n_atis  = input('Kac kez zar atilsin? (orn: 1000): ');
n_zar   = input('Her atista kac zar kullanilsin? (1 veya 2): ');

if n_zar < 1 || n_zar > 2
    fprintf('Gecersiz giris! 1 zar olarak ayarlandi.\n');
    n_zar = 1;
end

fprintf('\nSimulasyon basliyor: %d atis, %d zar...\n\n', n_atis, n_zar);

% --- Simülasyon ---
% n_zar=1 ise sonuclar 1-6, n_zar=2 ise 2-12 arasi
min_deger = n_zar;
max_deger = n_zar * 6;
aralik    = max_deger - min_deger + 1;

frekans = zeros(1, aralik);   % Her deger kac kez geldi
toplam  = 0;

for i = 1:n_atis
    sonuc = 0;
    for z = 1:n_zar
        sonuc = sonuc + randi(6);  
    end
    frekans(sonuc - min_deger + 1) = frekans(sonuc - min_deger + 1) + 1;
    toplam = toplam + sonuc;
end

% --- Istatistikler ---
ortalama = toplam / n_atis;

% En cok cikan degeri bul (mod) - dongu ile
en_cok_frekans = 0;
en_cok_deger   = min_deger;
en_az_frekans  = n_atis + 1;
en_az_deger    = min_deger;

for i = 1:aralik
    if frekans(i) > en_cok_frekans
        en_cok_frekans = frekans(i);
        en_cok_deger   = i + min_deger - 1;
    end
    if frekans(i) < en_az_frekans
        en_az_frekans = frekans(i);
        en_az_deger   = i + min_deger - 1;
    end
end

% --- Teorik Olasilik (tek zar icin 1/6, iki zar farkli) ---
fprintf('=========================================\n');
fprintf('            SONUCLAR\n');
fprintf('=========================================\n');
fprintf('  Atis sayisi          : %d\n', n_atis);
fprintf('  Ortalama deger       : %.2f\n', ortalama);
fprintf('  Teorik ortalama      : %.2f\n', (min_deger + max_deger) / 2);
fprintf('  En cok cikan deger   : %d  (%d kez)\n', en_cok_deger, en_cok_frekans);
fprintf('  En az cikan deger    : %d  (%d kez)\n', en_az_deger,  en_az_frekans);
fprintf('\nDeger   |  Gelme Sayisi  |  Oran%%  | Teorik%%\n');
fprintf('--------|----------------|---------|--------\n');

for i = 1:aralik
    deger   = i + min_deger - 1;
    oran    = (frekans(i) / n_atis) * 100;

    % Teorik olasilik hesabi (iki zar icin farkli)
    if n_zar == 1
        teorik = (1/6) * 100;
    else
        % Iki zarla d degeri kac turlu gelir?
        sayim = 0;
        for z1 = 1:6
            for z2 = 1:6
                if z1 + z2 == deger
                    sayim = sayim + 1;
                end
            end
        end
        teorik = (sayim / 36) * 100;
    end

    fprintf('   %3d  |     %6d     |  %5.1f  |  %5.1f\n', deger, frekans(i), oran, teorik);
end

% --- Grafikler ---
degerler = min_deger:max_deger;

% Teorik olasiliklar vektoru
teorik_vec = zeros(1, aralik);
for i = 1:aralik
    d = i + min_deger - 1;
    if n_zar == 1
        teorik_vec(i) = (1/6) * 100;
    else
        sayim = 0;
        for z1 = 1:6
            for z2 = 1:6
                if z1 + z2 == d
                    sayim = sayim + 1;
                end
            end
        end
        teorik_vec(i) = (sayim / 36) * 100;
    end
end

pratik_vec = (frekans / n_atis) * 100;

figure(1);

% Bar grafik - frekans
subplot(1, 2, 1);
bar(degerler, frekans, 'FaceColor', [0.2 0.6 0.9]);
title('Frekans Dagilimi');
xlabel('Zar Degeri');
ylabel('Gelme Sayisi');
grid on;

% Teorik vs Pratik karsilastirma
subplot(1, 2, 2);
bar(degerler, [pratik_vec; teorik_vec]', 0.8);
title('Pratik vs Teorik Olasilik (%)');
xlabel('Zar Degeri');
ylabel('Oran (%)');
legend('Pratik', 'Teorik');
grid on;

fprintf('\nGrafik gosterildi. Program tamamlandi!\n');