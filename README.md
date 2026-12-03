# Papieżator3000

Webowa aplikacja tworząca animację transformacji wgranego zdjęcia w kierunku
wbudowanego portretu Jana Pawła II.

Obliczenia odbywają się lokalnie w przeglądarce. Zdjęcie wejściowe nie jest
wysyłane na serwer.

## Uruchomienie lokalne

Wymagany jest Rust 1.85 oraz Trunk:

```sh
rustup target add wasm32-unknown-unknown
cargo install --locked trunk --version 0.21.14
trunk serve --release --open
```

## Wdrożenie na Vercel

Repozytorium zawiera `vercel.json` oraz skrypt budujący aplikację WebAssembly.
Vercel publikuje zawartość katalogu `dist`.

## Pochodzenie i licencje

Papieżator3000 bazuje na [Obamify](https://github.com/Spu7Nix/obamify),
udostępnionym na licencji MIT. Oryginalna licencja i informacja o prawach
autorskich znajdują się w pliku [LICENSE](LICENSE).

Portret Jana Pawła II w `assets/papiez-target.jpg` jest dołączony jako obraz
docelowy aplikacji.
