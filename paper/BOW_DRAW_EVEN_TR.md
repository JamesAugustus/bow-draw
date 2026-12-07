# Çift tabanlarda Bow Draw

James Augustus · ORCID [0009-0002-7286-7730](https://orcid.org/0009-0002-7286-7730)

Her çift taban için teklik, işaret düzeni ve derinlik

Sürüm 1.1, 6 Aralık 2026 · DOI [10.5281/zenodo.24902210](https://doi.org/10.5281/zenodo.24902210)

## Öz

Bow Draw 1.0'da [1], merkez binom katsayılarındaki eldelerin satır sayısına tam bir yerde, n(b)'de yetiştiğini her tek taban ve 2 tabanı için elle kanıtlamıştım. 4 ve üstü çift tabanlarda aynı cümle yalnız sayılmıştı, 2000'in altındaki her çift b için, ve kanıtını açık soru olarak yazmıştım.

Bu not o kanıtı verir. Çift tabanda bir hane, h + h toplamında, alttan ne gelirse gelsin, yalnız b/2 ve üstüyse elde verir. Elde saymak hane saymaya döner ve E_b(n) − n farkı n < 2b³ için, yani N < b³ olmak üzere n = 2N − 1 ya da n = 2N için, kapalı biçimde yazılır. Buradan her çift b ≥ 2 için n(b) = b³ + b² + b − 2'nin E_b(n) = n eşitliğinin tek çözümü olduğunu, farkın ondan önce eksi, ondan sonra artı olduğunu kanıtlıyorum. Çift b ≥ 4 için yayın derinliğini de kanıtlıyorum, bu [1]'de ölçülmüştü. En küçük değer −(b² − 2)'dir ve tam olarak b³ − b² − 1 ≤ n ≤ b³ − b² + b − 1 satırlarında alınır.

Kanıt bilgisayar gerektirmez. E_b(n(b)) = n(b) eşitliğini de elle verir, [1] çift tabanlarda bunun için polinom sertifikaları kullanmıştı. Her adım `tests/check_even_proof.py` ile 40'a kadar olan çift tabanlarda sayıyla denendi. Metin henüz ikinci bir kişi tarafından okunmadı ve biçimsel kanıta geçirilmedi.

## 1. Ne değişiyor

| [1]'deki cümle | [1]'deki durum | bu notla durum |
|---|---|---|
| Teorem 1 (varlık), çift b ≥ 4 | bilgisayar destekli kanıt | elle kanıt, bölüm 9 |
| Teorem 2 (teklik ve işaret), çift b ≥ 4 | ÖLÇÜLDÜ, 4 ≤ b < 2000 olan her çift b | kanıt, bölüm 13 |
| Çift b ≥ 4 için en küçük değer | ÖLÇÜLDÜ, 4 ≤ b < 600 olan her çift b | kanıt, bölüm 12 |
| Sayılan aralığın ötesinde çift b ≥ 4 için teklik | DENENMEDİ | kanıt, bölüm 13 |

2 tabanı [1]'in 5.5 bölümünde zaten kanıtlıydı. Buradaki kanıt onu özel durum olarak yeniden kapsar.

## 2. Gösterim

Gösterim [1]'dekidir. Taban b ≥ 2 bir tam sayıdır. carries_b(x, y), x ile y b tabanında toplanırken oluşan elde sayısıdır. k. satırda iki yarı, ⌊k/2⌋ ile ⌈k/2⌉ toplanır.

```text
E_b(n) = Σ_{k=1}^{n} carries_b(⌊k/2⌋, ⌈k/2⌉)
D_b(n) = E_b(n) − n
```

Bu notta b çifttir ve c = b/2. h ≥ 0 bir tam sayı olsun.

```text
σ(h) = h'nin b tabanındaki yazımında c ve üstü olan hanelerin sayısı
t(h) = h'nin yazımının sonundaki (b − 1) hanelerinin sayısı
```

10 tabanında örnek. σ(3759) = 3 (7, 5 ve 9), t(3799) = 2, t(3759) = 1, t(3750) = 0.

N ≥ 0 için

```text
f(N) = ⌊N/b⌋ + ⌊N/b²⌋ + ⌊N/b³⌋ + …
W(N) = Σ_{h=0}^{N−1} (2·σ(h) − 2)
Q(N) = W(N) − f(N)
```

## 3. Sonuçlar

**Teorem A (varlık, teklik ve işaret).** b ≥ 2 çift ve n(b) = b³ + b² + b − 2 olsun. O zaman

```text
1 ≤ n < n(b)   için   D_b(n) < 0
n = n(b)       için   D_b(n) = 0
n > n(b)       için   D_b(n) > 0
```

Demek ki E_b(n) = n olan tek n ≥ 1 sayısı n(b)'dir.

**Teorem B (derinlik).** b ≥ 4 çift olsun. D_b(n)'nin bütün n ≥ 1 üzerindeki en küçük değeri −(b² − 2)'dir. Bu değer tam olarak b³ − b² − 1 ≤ n ≤ b³ − b² + b − 1 satırlarında alınır.

n(b) = 2m* yazıyorum, m* = c·b² + c·b + c − 1. m*'ın haneleri (c, c, c − 1)'dir.

| b | 2 | 4 | 6 | 8 | 10 | 12 |
|---|---|---|---|---|---|---|
| m*'ın haneleri | (1, 1, 0) | (2, 2, 1) | (3, 3, 2) | (4, 4, 3) | (5, 5, 4) | (6, 6, 5) |
| n(b) | 12 | 82 | 256 | 582 | 1108 | 1882 |
| D_b'nin en küçük değeri | −2 | −14 | −34 | −62 | −98 | −142 |

## 4. Fikir

Tek tabanda tam ortada bir hane vardır, r = (b − 1)/2. Bu hane h + h toplamında yalnız alttan elde gelirse elde verir. [1]'deki tek taban kanıtının bütün zorluğu bu haneden gelir.

Çift tabanda orta hane yoktur. c'den küçük bir hane h + h toplamında hiç elde vermez, c ve üstü bir hane her zaman verir. Alttan ne geldiği sonucu değiştirmez. Elde yürümez, elde sayısı hane sayısına döner ve kanıttaki her toplam tam olarak yazılır.

## 5. İki satır lemması

**Lemma 1 (çift satırlar).** carries_b(h, h) = σ(h).

*Kanıt.* Bir hanede d + d + e toplanır, d hanedir, e ∈ {0, 1} alttan gelen eldedir. Elde çıkması için 2d + e ≥ b = 2c gerekir. d ≥ c ise 2d ≥ 2c, elde çıkar. d ≤ c − 1 ise 2d + e ≤ 2c − 1, elde çıkmaz. Demek ki bir hane yalnız c ve üstüyse elde verir. ∎

**Lemma 2 (tek satırlar).** carries_b(h, h + 1) = σ(h) − t(h).

*Kanıt.* t = t(h) olsun. h'nin son t hanesi b − 1'dir, sonraki hane d en çok b − 2'dir. h + 1'in son t hanesi 0'dır, sonraki hanesi d + 1'dir, daha üstteki haneleri h ile aynıdır.

```text
        üst haneler   d      b−1  b−1 … b−1        h
      + üst haneler   d+1     0    0  …  0         h + 1
```

Son t hanede (b − 1) + 0 toplanır, elde çıkmaz. Sonraki hanede d + (d + 1) = 2d + 1 toplanır, bu yalnız d ≥ c iken b'ye ulaşır. Üst haneler Lemma 1'deki gibidir, her biri yalnız c ve üstüyse elde verir.

Demek ki elde veren haneler, h'nin c ve üstü hanelerinden sondaki t tanesi dışında kalanlardır. Sondaki haneler b − 1 ≥ c'dir ve σ(h) içinde sayılmıştır. Sonuç σ(h) − t(h) olur. ∎

2 tabanında σ(h), h'nin ikili yazımındaki 1'lerin sayısıdır ve bu iki lemma [1]'in 5.5 bölümündeki iki eşitliğe döner.

[1]'deki Lemma 1, tek tabanlarda carries_b(h, h + 1) = carries_b(h + 1, h + 1) der, ve [1]'in 6.3 bölümü bunun çift tabanlarda tutmadığını gösterir. Çift tabanda onun yerine geçen, buradaki Lemma 2'dir.

## 6. Sayaç

**Lemma 3.** Her N ≥ 1 için

```text
D_b(2N − 1) = 1 + Q(N)
D_b(2N)     = Q(N) + σ(N)
```

*Kanıt.* 1'den 2N − 1'e kadar olan satırlar, h = 1, …, N − 1 için çift satırlar k = 2h ve h = 0, …, N − 1 için tek satırlar k = 2h + 1'dir. σ(0) = 0 olduğundan Lemma 1 ve 2 ile

```text
E_b(2N − 1) = Σ_{h=0}^{N−1} (2·σ(h) − t(h))
```

t(h), bⁱ'nin h + 1'i böldüğü i ≥ 1 üslerinin sayısıdır. h, 0'dan N − 1'e giderken j = h + 1 sayısı 1'den N'ye gider ve bunların ⌊N/bⁱ⌋ tanesi bⁱ ile bölünür. O hâlde t(h)'lerin toplamı f(N)'dir. Satır sayısı olan 2N − 1 çıkarılınca

```text
D_b(2N − 1) = Σ_{h=0}^{N−1} (2·σ(h) − 2) + 1 − f(N) = 1 + Q(N)
```

2N. satır Lemma 1'e göre σ(N) elde verir, D_b(2N) = D_b(2N − 1) + σ(N) − 1. ∎

Bundan sonra kanıt yalnız Q(N) ve σ(N) ile yürür.

## 7. Üç haneli N için kapalı biçim

**Lemma 4.** N < b³ ve N'nin haneleri (d₂, d₁, d₀) olsun, u = 2·max(0, d₀ − c) yazılsın. O zaman Q(N) = W(N) − d₂·(b + 1) − d₁ ve

| üst hane | orta hane | W(N) |
|---|---|---|
| d₂ < c | d₁ < c | −d₁·b − 2·min(d₀, c) |
| d₂ < c | d₁ ≥ c | −(b − d₁)·b + u |
| d₂ ≥ c | d₁ < c | 2·(d₂ − c)·b² + d₁·b + u |
| d₂ ≥ c | d₁ ≥ c | 2·(d₂ − c)·b² + (3d₁ − b)·b + u + 2d₀ |

*Kanıt.* σ(h) üç hanenin katkılarının toplamıdır. h < N sayıları içinde belli bir hanesi c ve üstü olanlar sayılır.

```text
birler hanesi    (d₂·b + d₁)·c + max(0, d₀ − c)
b'ler hanesi     d₂·c·b + [d₁ ≥ c]·((d₁ − c)·b + d₀)
b²'ler hanesi    [d₂ ≥ c]·(N − c·b²)
```

İlk satırda her tam b'lik turda c tane sayı vardır, son yarım turda d₀ − c tane, ya da hiç. Öbür iki satır aynı sayımın bir üst hanedeki hâlidir.

W(N), bu üç sayının toplamının iki katından 2N = 2d₂b² + 2d₁b + 2d₀ çıkarılarak bulunur. 2c = b ile ilk satırın iki katı d₂b² + d₁b + 2·max(0, d₀ − c), ikincinin iki katı d₂b² + 2·[d₁ ≥ c]·((d₁ − c)b + d₀) olur. d₂b² terimleri 2N ile götürür ve

```text
W(N) = −d₁·b − 2d₀ + 2·max(0, d₀ − c)
       + 2·[d₁ ≥ c]·((d₁ − c)·b + d₀) + 2·[d₂ ≥ c]·(N − c·b²)
```

kalır. −2d₀ + 2·max(0, d₀ − c) = −2·min(d₀, c) olduğundan dört durum tablodaki gibidir.

N < b³ için f(N) = ⌊N/b⌋ + ⌊N/b²⌋ = (d₂·b + d₁) + d₂. ∎

## 8. Ok düşmeden önce

**Adım 1.** 1 ≤ N < m* için Q(N) ≤ −2 ve Q(N) + σ(N) ≤ −1.

N < m* demek, N'nin haneleri sözlük sırasında (c, c, c − 1)'den küçük demektir. Dört durum vardır.

**Durum A, d₂ < c ve d₁ < c.** Q = −(d₁ + d₂)·(b + 1) − 2·min(d₀, c) ve σ(N), d₀ ≥ c ise 1, değilse 0'dır.

- d₀ ≥ c ise Q ≤ −b ≤ −2 ve Q + σ ≤ −b + 1 ≤ −1.
- 1 ≤ d₀ < c ise Q ≤ −2 ve σ = 0.
- d₀ = 0 ise N ≥ 1 olduğundan d₁ + d₂ ≥ 1, Q ≤ −(b + 1) ve σ = 0.

**Durum B, d₂ < c ve d₁ ≥ c.** d₁ ≤ b − 1 olduğundan −(b − d₁)·b ≤ −b. d₀ ≤ b − 1 olduğundan u ≤ b − 2. O hâlde W ≤ −2 ve Q ≤ −2 − d₁ ≤ −2 − c. σ ≤ 2 ile Q + σ ≤ −c ≤ −1.

**Durum C, d₂ = c ve d₁ < c.** Q = d₁·b + u − c·(b + 1) − d₁ = −(c − d₁)·b − c − d₁ + u. c − d₁ ≥ 1 ve u ≤ b − 2 olduğundan Q ≤ −2 − c. σ ≤ 2 ile Q + σ ≤ −c ≤ −1.

**Durum D, d₂ = c, d₁ = c ve d₀ ≤ c − 2.** Burada 3d₁ − b = c ve u = 0. W = c·b + 2d₀ ve Q = c·b + 2d₀ − c·(b + 1) − c = 2d₀ − b ≤ −4. σ = 2 ile Q + σ ≤ −2.

Dört durum 1 ≤ N < m* aralığının tamamını kaplar. ∎

Lemma 3 ile D_b(2N − 1) = 1 + Q(N) ≤ −1 ve D_b(2N) = Q(N) + σ(N) ≤ −1. Yani 1 ≤ n ≤ 2m* − 2 için D_b(n) < 0.

## 9. Okun düştüğü yer

**Adım 2.** Q(m*) = −2 ve σ(m*) = 2.

m*'ın haneleri (c, c, c − 1)'dir. Durum D'deki hesap d₀ = c − 1 ile Q = 2·(c − 1) − b = −2 verir. c, c ve c − 1 haneleri σ = 2 verir. ∎

Lemma 3 ile D_b(2m* − 1) = 1 − 2 = −1 ve D_b(2m*) = −2 + 2 = 0. Ok n(b) = 2m*'a düşer, bir önceki satır hâlâ eksidir. Bu, [1]'deki Teorem 1'in çift tabanlar için sertifikasız kanıtıdır.

## 10. Ok düştükten sonra, üç hane

**Adım 3.** m* < N < b³ için Q(N) ≥ 0 ve σ(N) ≥ 1.

Üst hane c ve üstüdür, σ(N) ≥ 1. Q için dört durum vardır.

**d₂ = c, d₁ = c, d₀ ≥ c.** W = c·b + 2·(d₀ − c) + 2d₀ ve Q = 4d₀ − 2c − b = 4·(d₀ − c) ≥ 0.

**d₂ = c, d₁ > c.** Q ≥ (3d₁ − b)·b − c·(b + 1) − d₁ = 3·(d₁ − c)·b − c − d₁. İlk terim en az 3b'dir, c + d₁ ise 2b'den küçüktür. Q > b.

**d₂ > c, d₁ < c.** Q ≥ 2·(d₂ − c)·b² − d₂·(b + 1) ≥ 2b² − (b − 1)·(b + 1) = b² + 1.

**d₂ > c, d₁ ≥ c.** 3d₁ − b ≥ c olduğundan Q ≥ 2b² + c·b − (b − 1)·(b + 1) − (b − 1) > 0. ∎

Lemma 3 ile D_b(2N − 1) = 1 + Q(N) ≥ 1 ve D_b(2N) = Q(N) + σ(N) ≥ 1.

En küçük değerler oktan hemen sonradır. N = m* + 1'in haneleri (c, c, c)'dir, Q = 0 ve σ = 3. Yani D_b(n(b) + 1) = 1 ve D_b(n(b) + 2) = 3.

## 11. Ok düştükten sonra, dört ve daha çok hane

**Lemma 5 (blok kuralı).** J ≥ 1, 1 ≤ d ≤ b − 1 ve 0 ≤ y < b^J olsun. O zaman

```text
W(d·b^J + y) = d·(J − 2)·b^J + 2·max(0, d − c)·b^J + W(y) + 2·[d ≥ c]·y
```

*Kanıt.* h < d·b^J + y sayıları h = e·b^J + x diye yazılır. Ya e < d ve x < b^J, ya da e = d ve x < y. Üst hane e yalnız c ve üstüyse sayılır, σ(h) = σ(x) + [e ≥ c]. Tam bir blokta x < b^J için σ(x)'lerin toplamı J·c·b^(J−1)'dir, çünkü J hanenin her birinde sayıların yarısının hanesi c ve üstüdür. O hâlde W(b^J) = 2·J·c·b^(J−1) − 2·b^J = (J − 2)·b^J. d tam blok d·(J − 2)·b^J verir. Üst hanesi c ve üstü olan max(0, d − c) bloğun her biri ayrıca 2·b^J verir. Yarım kalan blok W(y) + 2·[d ≥ c]·y verir. ∎

**Lemma 6.** Her y ≥ 0 için W(y) ≥ −b²/2.

*Kanıt.* y < b² için Lemma 4'ün ilk iki satırı d₂ = 0 ile geçerlidir. d₁ < c ise W = −d₁·b − 2·min(d₀, c) ≥ −(c − 1)·b − b = −c·b. d₁ ≥ c ise b − d₁ ≤ c ve W ≥ −c·b. İki durumda da W ≥ −c·b = −b²/2.

y ≥ b² için y = d·b^J + y′ yazılır, J ≥ 2. Lemma 5'teki öbür üç terim eksi değildir, W(y) ≥ W(y′). Hane sayısı üzerinden tümevarımla sonuç çıkar. ∎

**Adım 4.** N ≥ b³ için Q(N) ≥ 1.

N = d·b^J + y yazılsın, J ≥ 3, d ≥ 1 ve y < b^J.

*b ≥ 4 için.* Lemma 5 ve 6 ile W(N) ≥ d·(J − 2)·b^J − b²/2 ≥ d·b^J − b²/2. Öte yandan

```text
f(N) < N/(b − 1) < (d + 1)·b^J/(b − 1) ≤ 2d·b^J/3
```

O hâlde Q(N) > d·b^J/3 − b²/2 ≥ b³/3 − b²/2 = b²·(2b − 3)/6. Bu b = 4'te 13'ten büyüktür ve b ile artar.

*b = 2 için.* Burada c = 1 ve d = 1. Lemma 5 ile W(N) = (J − 2)·2^J + W(y) + 2y. 2 tabanında f(N) = N − σ(N), bu Legendre formülüdür [2]. O hâlde

```text
Q(N) = (J − 3)·2^J + W(y) + y + σ(N)
```

y = 0 ise W(0) = 0 ve σ(N) = 1, Q ≥ 1. y ≥ 1 ise Lemma 6 ile W(y) ≥ −2 ve σ(N) ≥ 2, Q ≥ −2 + 1 + 2 = 1. ∎

Lemma 3 ile D_b(2N − 1) = 1 + Q(N) ≥ 2 ve D_b(2N) = Q(N) + σ(N) ≥ 1.

## 12. Derinlik

**Adım 5.** b ≥ 4 olsun. Her N ≥ 1 için D_b(2N − 1) ≥ −(b² − 2) ve D_b(2N) ≥ −(b² − 2). Eşitlik tam olarak N'nin haneleri (c − 1, c, d₀) iken olur, tek satır 2N − 1 için d₀ ≤ c ile, çift satır 2N için d₀ ≤ c − 1 ile.

Adım 2, 3 ve 4 ile N ≥ m* için D_b ≥ −1. N < m* için bölüm 8'deki dört durum yeniden kullanılır.

**Durum A.** d₁ ve d₂ en çok c − 1'dir, Q ≥ −(b − 2)·(b + 1) − 2·min(d₀, c). d₀ ≥ c ise Q ≥ −b² + 2 ve σ = 1, iki satır da en az −b² + 3'tür. d₀ < c ise Q ≥ −(b − 2)·(b + 1) − (b − 2) = −b² + 4.

**Durum B.** Q = −b² + d₁·(b − 1) + u − d₂·(b + 1). Bu, d₁ = c ve d₂ = c − 1 için en küçüktür, orada c·(b − 1) − (c − 1)·(b + 1) = b − 2c + 1 = 1. O hâlde

```text
Q ≥ −b² + 1 + u,    eşitlik tam olarak d₁ = c ve d₂ = c − 1 iken
```

Tek satır D_b(2N − 1) = 1 + Q ≥ −b² + 2 + u verir, eşitlik ayrıca u = 0, yani d₀ ≤ c iken olur. Çift satırda σ = 1 + [d₀ ≥ c], D_b(2N) ≥ −b² + 2 + u + [d₀ ≥ c], bunun −b² + 2'ye eşit olması ayrıca d₀ < c iken olur.

**Durum C.** Q = −(c − d₁)·b − c − d₁ + u, d₁ ile artar, Q ≥ −c·b − c = −b²/2 − b/2. İki satır da en az 1 − b²/2 − b/2'dir, bu −b² + 2'den büyüktür çünkü (b − 2)·(b + 1) > 0.

**Durum D.** Q = 2d₀ − b ≥ −b, iki satır da en az 1 − b'dir. ∎

Haneleri (c − 1, c, d₀) olan sayılar N = (b³ − b²)/2 + d₀'dır. d₀ = 0, …, c için tek satırlar 2N − 1, b³ − b² − 1'den b³ − b² + b − 1'e ikişer ikişer gider. d₀ = 0, …, c − 1 için çift satırlar 2N bunların arasındaki sayılardır. Birlikte b³ − b² − 1 ≤ n ≤ b³ − b² + b − 1 olan bütün n'lerdir.

b = 2 için −(b² − 2) = −2 yine en küçük değerdir, ama n = 3, 4, 5'te ve yeniden n = 7, 8, 9'da alınır.

## 13. Teoremlerin kanıtı

| N | D_b(2N − 1) | D_b(2N) | adım |
|---|---|---|---|
| 1 ≤ N < m* | ≤ −1 | ≤ −1 | 1 |
| N = m* | −1 | 0 | 2 |
| m* < N < b³ | ≥ 1 | ≥ 1 | 3 |
| N ≥ b³ | ≥ 2 | ≥ 1 | 4 |

Her n ≥ 1, bir N ≥ 1 için 2N − 1 ya da 2N'dir, tablo bütün satırları kaplar. D_b(n) yalnız n = 2m* = b³ + b² + b − 2 için sıfırdır. Ondan önce eksi, ondan sonra artıdır. Bu Teorem A'dır. Teorem B, Adım 5 ve ardındaki satır listesidir. ∎

İlk en dipten oka olan uzaklık, [1]'de en dibin ölçülen yerine dayanarak 2b² + b − 1 diye verilmişti. Artık kanıtlıdır, n(b) − (b³ − b² − 1) = 2b² + b − 1.

## 14. Sayıyla sınama

`tests/check_even_proof.py` 40'a kadar her çift b için şunları dener. Her taban için bir satır yazar, PASS ya da tutmayan adımların adları. N aralığı b ≤ 16 için b⁴ + 2b³'e, daha büyük b için 3b³'e kadardır.

| ad | denenen |
|---|---|
| lemma1 | Lemma 1, her h için |
| lemma2 | Lemma 2, her h için |
| lemma3 | Lemma 3, eldeler tek tek sayılarak bulunan D_b(n) ile |
| lemma4 | Lemma 4, her N < b³ için |
| before | Adım 1 ve 2 |
| after | Adım 3 ve 4 |
| lemma6 | Lemma 6 |
| depth | Teorem B, değer ve satırların tam kümesi |
| unique | tek çözüm b³ + b² + b − 2 |

Bütün tabanlar geçti. Ham çıktı `tests/RESULTS.md` bölüm 13'tedir.

`tests/check_even_independent.py` bu nottaki formüllerin hiçbirini kullanmaz. Yalnız eldeleri satır satır sayar, 64'e kadar her çift b ve her n ≤ 3b³ + 300 için, ve sıfırı, işaretleri, en küçük değeri ve alındığı satırları Teorem A ve B ile karşılaştırır. 32 tabanın hepsi uyuyor (`tests/RESULTS.md` bölüm 14).

[1]'deki ekran kartı sayımı da, 2000'in altındaki her çift b için her n ≤ 3b³ + 300, aynı sonucu vermişti.

## 15. Tek ve çift tabanlar yan yana

| | tek taban, [1] bölüm 5.4 | çift taban, bu not |
|---|---|---|
| elde kuralı | orta hane alttan gelen eldeye bakar | her hane yalnız kendine bakar |
| tek satırlar | carries_b(h, h + 1) = carries_b(h + 1, h + 1) | carries_b(h, h + 1) = σ(h) − t(h) |
| sayaç | G(m) = Σ (κ(h) − 1), blok blok izlenir | Q(N) = W(N) − f(N), kapalı biçim |
| sıfırdan geçiş | kesin artan bir aralığın içinde | m*'da −1, 0, 1 |
| en küçük değer | −(b − 1)·(b + 2), b³ − 1 satırında | −(b² − 2), b³ − b² − 1'den başlayan b + 1 satırda |

## 16. Sınırlar

1. Bu, adım adım sayıyla denenmiş yazılı bir kanıttır. İkinci bir kişi tarafından okunmadı ve bir kanıt yardımcısında biçimsel olarak yazılmadı.
2. Çift tabanlar için bu cümleleri [1] için okuduğum kaynaklarda bulmadım. Bilinen sonuçlar olabilir.
3. Not, [1]'in bileşik m ile ilgili açık sorularını değiştirmez.

## Teşekkür

Sürüm 1.0'da çift tabanları saymış ve sayımın neden tuttuğunu görmüştüm, ama genel bir kanıt yazmamıştım. Dakka Üniversitesi Uygulamalı Matematik Bölümü'nde yardımcı profesör Md. Shorif Hossan'a teşekkür ederim. Kalan çift tabanlarda tekliğin ilginç bir yön olacağını söylemesiyle saymanın yetmediğini gördüm ve dikkatimi bakmam gereken soruya geri çevirdim. Sürüm 1.1'de kanıtı vermeye çalıştım.

## Kaynaklar

1. J. Augustus, "Bow Draw: where the carries of the central binomial coefficients catch up with the number of rows", sürüm 1.0, 2026, doi:10.5281/zenodo.24451375, https://github.com/JamesAugustus/bow-draw.
2. A.-M. Legendre, Essai sur la théorie des nombres, ikinci baskı, Courcier, Paris, 1808.
