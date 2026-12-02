cask "ip-trx-ctrl" do
  arch arm: "arm64", intel: "x64"

  version "0.4.0"
  sha256 arm:   "1d5793117e041f0189ef27c4f3ab780db55c07f487289879eee56d17214566a9",
         intel: "89a7f5ac2448f2a718a5d8cb02c3ac6ea1508b86c0b2cbc1fa82aeff09e49d78"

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
