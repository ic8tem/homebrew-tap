cask "ip-trx-ctrl" do
  arch arm: "arm64", intel: "x64"

  version "0.5.4"
  sha256 arm:   "0dba6b8437926c7afbcf7fca1e52c2c6688216d0ff21079565fb71b4044595cd",
         intel: "c1a57769153eba8abd864e5b2f3eb1dcd85762aca8610d77fc1d207412497615"

  on_arm do
    depends_on :macos
  end
  on_intel do
    depends_on macos: :big_sur
  end

  url "https://github.com/ic8tem/IP-TRX-CTRL/releases/download/v#{version}/IP-TRX-CTRL-#{version}-osx-#{arch}.dmg"
  name "IP-TRX-CTRL"
  desc "Remote control of an amateur radio transceiver over the internet"
  homepage "https://github.com/ic8tem/IP-TRX-CTRL"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true

  app "IP-TRX-CTRL.app"

  zap trash: [
    "~/.config/IP-TRX-CTRL",
    "~/Library/Application Support/IP-TRX-CTRL",
    "~/Library/Preferences/it.ic8tem.iptrxctrl.plist",
    "~/Library/Saved Application State/it.ic8tem.iptrxctrl.savedState",
  ]

  caveats <<~EOS
    IP-TRX-CTRL is not notarized by Apple. On first launch macOS may block it:
    open System Settings > Privacy & Security and click "Open Anyway"
    (on older macOS: right-click the app > Open).
    IP-TRX-CTRL non è notarizzato da Apple. Al primo avvio macOS può bloccarlo:
    Impostazioni di Sistema > Privacy e sicurezza > "Apri comunque"
    (sui macOS più vecchi: clic destro sull'app > Apri).

    CAT control via Hamlib needs rigctld / il controllo CAT con Hamlib richiede rigctld:
      brew install hamlib
  EOS
end
