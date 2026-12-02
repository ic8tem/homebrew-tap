# Homebrew tap di IC8TEM · IC8TEM's Homebrew tap

🇮🇹 Programmi di [IC8TEM](https://ic8tem.github.io) per macOS, installabili con [Homebrew](https://brew.sh).
🇬🇧 [IC8TEM](https://ic8tem.github.io)'s programs for macOS, installable with [Homebrew](https://brew.sh).

## IP-TRX-CTRL

Comando a distanza della radio via internet · Remote control of an amateur radio transceiver over the internet —
[github.com/ic8tem/IP-TRX-CTRL](https://github.com/ic8tem/IP-TRX-CTRL)

```sh
brew tap ic8tem/tap
brew trust --cask ic8tem/tap/ip-trx-ctrl   # Homebrew chiede di fidarsi del tap · Homebrew asks you to trust the tap
brew install --cask ic8tem/tap/ip-trx-ctrl
brew install hamlib          # facoltativo: CAT con Hamlib · optional: CAT control via Hamlib
```

Apple Silicon (M1–M4) e Intel, macOS 11 o successivo · Apple Silicon (M1–M4) and Intel, macOS 11 or later.

🇮🇹 Il programma non è notarizzato da Apple: al primo avvio apri *Impostazioni di Sistema › Privacy e sicurezza* e scegli
**Apri comunque**. Il programma si aggiorna da solo; `brew upgrade --cask ip-trx-ctrl` funziona lo stesso.
Il tap viene aggiornato automaticamente a ogni nuova versione.

🇬🇧 The program is not notarized by Apple: on first launch open *System Settings › Privacy & Security* and click
**Open Anyway**. The program updates itself; `brew upgrade --cask ip-trx-ctrl` works too.
The tap is updated automatically for every new release.

Disinstallazione · Uninstall: `brew uninstall --cask ip-trx-ctrl` (`--zap` toglie anche le impostazioni · also removes the settings).
