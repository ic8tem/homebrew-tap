cask "yaec" do
  arch arm: "apple-silicon", intel: "intel"

  version "1.9.18"
  sha256 "0bd41c00aff33e17e1cc51bb87922d25d7fd550605c4288e66c5d1e3b85ea5a0"

  on_arm do
    depends_on :macos
  end
  on_intel do
    depends_on macos: :big_sur
  end

  url "https://github.com/ic8tem/YAEC/releases/download/v#{version}/YAEC-#{version}-mac-#{arch}-app.zip"
  name "YAEC"
  name "Yet Another EME Calc"
  desc "Moon position, path loss, degradation and Doppler for EME radio amateurs"
  homepage "https://github.com/ic8tem/YAEC"

  livecheck do
    url :url
    strategy :github_latest
  end

  # il lanciatore di YAEC.app si aggiorna da solo da GitHub (dalla 1.9.18)
  auto_updates true
  depends_on cask: "xquartz"
  depends_on formula: "mono"

  app "YAEC.app"

  zap trash: "~/Library/Application Support/YAEC"

  caveats <<~EOS
    YAEC is not notarized by Apple. On first launch macOS may block it:
    open System Settings > Privacy & Security and click "Open Anyway"
    (on older macOS: right-click the app > Open).
    YAEC runs on Mono and draws its windows through XQuartz (both installed with it).
    If XQuartz was just installed, log out of macOS and back in before the first start.
    YAEC updates itself; if it ever stops at startup it offers to send an error report.

    YAEC non è notarizzato da Apple. Al primo avvio macOS può bloccarlo:
    Impostazioni di Sistema > Privacy e sicurezza > "Apri comunque"
    (sui macOS più vecchi: clic destro sull'app > Apri).
    YAEC funziona con Mono e disegna le finestre tramite XQuartz (installati insieme).
    Se XQuartz è appena stato installato, esci da macOS e rientra prima del primo avvio.
    YAEC si aggiorna da solo; se si ferma all'avvio propone di inviare un rapporto d'errore.
  EOS
end
