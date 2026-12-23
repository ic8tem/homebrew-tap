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

## YAEC

Calcolatore EME: posizione della Luna, perdite, degradazione e Doppler · EME calculator: Moon position, path loss, degradation and Doppler —
[github.com/ic8tem/YAEC](https://github.com/ic8tem/YAEC)

```sh
brew tap ic8tem/tap
brew trust --cask ic8tem/tap/yaec
brew install --cask ic8tem/tap/yaec
```

🇮🇹 Installa anche Mono e XQuartz. Se XQuartz è appena stato installato, esci da macOS e rientra prima del primo avvio.
YAEC si aggiorna da solo; se si ferma all'avvio propone di mandare all'autore un rapporto d'errore.
In alternativa, senza Homebrew: `curl -fsSL https://raw.githubusercontent.com/ic8tem/YAEC/main/packaging/macos/install.sh | bash`.

🇬🇧 Mono and XQuartz are installed too. If XQuartz was just installed, log out of macOS and back in before the first start.
YAEC updates itself; if it ever stops at startup it offers to send the author an error report.
Without Homebrew: `curl -fsSL https://raw.githubusercontent.com/ic8tem/YAEC/main/packaging/macos/install.sh | bash`.

Disinstallazione · Uninstall: `brew uninstall --cask yaec` (`--zap` toglie anche impostazioni e dati · also removes settings and data).

## YA-MS

Efficienza degli sciami meteorici per il meteor scatter · Meteor shower efficiency for meteor scatter —
[github.com/ic8tem/YA-MS](https://github.com/ic8tem/YA-MS)

```sh
brew tap ic8tem/tap
brew trust --cask ic8tem/tap/ya-ms
brew install --cask ic8tem/tap/ya-ms
```

Apple Silicon e Intel, macOS 11 o successivo · Apple Silicon and Intel, macOS 11 or later.

🇮🇹 Si installa la cartella *YA-MS* in Applicazioni (YA-MS.app con accanto `data`). Il programma si aggiorna da solo;
`brew upgrade --cask ya-ms` funziona lo stesso e il tap segue da solo ogni nuova versione. Se macOS blocca il primo
avvio: *Impostazioni di Sistema › Privacy e sicurezza* › **Apri comunque**.

🇬🇧 The *YA-MS* folder goes to Applications (YA-MS.app with `data` beside it). The program updates itself;
`brew upgrade --cask ya-ms` works too and the tap follows every new release automatically. If macOS blocks the first
launch: *System Settings › Privacy & Security* › **Open Anyway**.

Disinstallazione · Uninstall: `brew uninstall --cask ya-ms` (`--zap` toglie anche impostazioni e dati · also removes settings and data).

## YA-PROP

Mappe di propagazione HF dalla propria stazione, calcolate con VOACAP · HF propagation maps from your station, computed
with VOACAP — [github.com/ic8tem/YA-PROP](https://github.com/ic8tem/YA-PROP)

```sh
brew tap ic8tem/tap
brew trust --cask ic8tem/tap/ya-prop
brew install --cask ic8tem/tap/ya-prop
```

Apple Silicon e Intel, macOS 14 Sonoma o successivo · Apple Silicon and Intel, macOS 14 Sonoma or later.

🇮🇹 Si installa la cartella *YA-PROP* in Applicazioni (YA-PROP.app con accanto `YA-PROP.ini` e `Dati`). Non è notarizzato da
Apple: al primo avvio *Impostazioni di Sistema › Privacy e sicurezza* › **Apri comunque**. Si aggiorna con
`brew upgrade --cask ya-prop`; il tap segue da solo ogni nuova versione.

🇬🇧 The *YA-PROP* folder goes to Applications (YA-PROP.app with `YA-PROP.ini` and `Dati` beside it). Not notarized by Apple:
on first launch *System Settings › Privacy & Security* › **Open Anyway**. Update with `brew upgrade --cask ya-prop`;
the tap follows every new release automatically.

Disinstallazione · Uninstall: `brew uninstall --cask ya-prop` (`--zap` toglie anche impostazioni e dati · also removes settings and data).
