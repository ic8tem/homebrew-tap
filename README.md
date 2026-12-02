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

## YA-NEC

Simulatore d'antenne a fili NEC-2 per radioamatori · NEC-2 wire antenna simulator for radio amateurs —
[github.com/ic8tem/YA-NEC](https://github.com/ic8tem/YA-NEC)

```sh
brew tap ic8tem/tap
brew trust --cask ic8tem/tap/ya-nec
brew install --cask ic8tem/tap/ya-nec
```

🇮🇹 Si installa la cartella *YA-NEC* in Applicazioni (YA-NEC.app con accanto `data`, dove stanno impostazioni e modelli).
Non è notarizzato da Apple: al primo avvio *Impostazioni di Sistema › Privacy e sicurezza* › **Apri comunque**.
Si aggiorna con `brew upgrade --cask ya-nec`; il tap segue da solo ogni nuova versione.

🇬🇧 The *YA-NEC* folder goes to Applications (YA-NEC.app with `data` beside it, holding settings and models).
Not notarized by Apple: on first launch *System Settings › Privacy & Security* › **Open Anyway**.
Update with `brew upgrade --cask ya-nec`; the tap follows every new release automatically.

## YA-GT

Mappa degli spot di un nominativo (PSKReporter, RBN, DX cluster) con la propagazione VOACAP · Spot map of a callsign
(PSKReporter, RBN, DX cluster) with VOACAP propagation — [github.com/ic8tem/ya-gt](https://github.com/ic8tem/ya-gt)

```sh
brew tap ic8tem/tap
brew trust --cask ic8tem/tap/ya-gt
brew install --cask ic8tem/tap/ya-gt
```

Apple Silicon e Intel, macOS 14 Sonoma o successivo · Apple Silicon and Intel, macOS 14 Sonoma or later.

🇮🇹 Si installa la cartella *YA-GT* in Applicazioni (YA-GT.app con accanto `YA-GT.ini` e `Dati`). Non è notarizzato da
Apple: al primo avvio *Impostazioni di Sistema › Privacy e sicurezza* › **Apri comunque**. YA-GT avvisa quando esce una
versione nuova; si aggiorna con `brew upgrade --cask ya-gt` e il tap segue da solo ogni nuova versione.

🇬🇧 The *YA-GT* folder goes to Applications (YA-GT.app with `YA-GT.ini` and `Dati` beside it). Not notarized by Apple:
on first launch *System Settings › Privacy & Security* › **Open Anyway**. YA-GT tells you when a new version is out;
update with `brew upgrade --cask ya-gt`; the tap follows every new release automatically.
