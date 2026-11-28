# Zadanie wdrożeniowe - Sekcja IT-DevOps - Raptors - rozwiązanie
Podstawowa konfiguracja systemu NixOS oparta na systemie flake'ów oraz konfiguracja usługi Umami za reverse proxy Traefik - system Podman Quadlets.
Realizacja w ramach zadania wdrożeniowego podczas rekrutacji do koła naukowego Raptors (Politechnika Łódzka).

## Sprawozdanie
Sprawozdanie z efektami pracy nad zadaniem dostępne jest w pliku [report.pdf](./report.pdf).

## Część zerowa (opcjonalna) - rex-vm
Sklonowane celem wykonania zadania repozytorium znajduje się [tutaj](https://github.com/BlacksQare/raptors-nixos-config/tree/master).

## Część pierwsza (obowiązkowa) - NixOS
Konfiguracja (pełna zawartość folderu `/etc/nixos`) do wglądu znajduje się w folderze [nixos-config](./nixos-config/). Testowane na NixOS 26.05. Ustawienia zakładają:
- istnienie dwóch systemów: `adrian-vm` i `klewin-vm`
- istnienie w obu konfiguracjach pakietów cowsay i git, a także aktywnego serwera SSH
- istnienie w systemie `adrian-vm` pakietu btop
- możliwość logowania się poprzez SSH przez konto `root` w systemie `adrian-vm`
- istnienie w systemie `klewin-vm` pakietu fastfetch, powłoki zsh i aliasu fast prowadzącego do fastfetch

Konfiguracja zakłada także deklaratywnie nadane hasła dla kont `nixos` i `root`. Konfiguracja nie nadpisuje poprzednich haseł dla tych kont w już istniejącym systemie.
Hasło domyślne dla obu kont: `123456`
**⚠️ To hasło służy tylko do weryfikacji oraz zapewnienia powtarzalności środowisk opartych na niniejszej konfiguracji. Należy je jak najszybciej zmienić w przypadku innego zastosowania, szczególnie produkcyjnego.**

Przełączanie się między systemami: `sudo nixos-rebuild switch --flake .#<nazwa-systemu>`

## Część druga (obowiązkowa) - Podman Quadlets
Konfiguracja kontenerów, obrazu i sieci do wglądu znajduje się w folderze [umami-quadlet](./umami-quadlet/). Testowane pod systemem Linux w dystrybucji Fedora, wersja 45, edycja Server. Zawiera:
- deklarację kontenerów usług Umami, PostgreSQL i Traefik
- wystawienie usługi Umami poprzez reverse proxy na porcie `8080`
- przeniesienie dashboardu Traefika na port `8081` celem uniknięcia kolizji
- wykorzystanie systemu Labeli
- działanie pod domeną `umami.adrian-klewin.local` wpisaną do `/etc/hosts`

Konfigurację pisałem i testowałem w trybie rootless. Wykorzystanie portu 8080 nie wymaga zmiany ustawień jądra celem odblokowania niższych portów.