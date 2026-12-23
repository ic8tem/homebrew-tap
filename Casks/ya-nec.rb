cask "ya-nec" do
  arch arm: "apple-silicon", intel: "intel"

  version "1.11.5"
  sha256 arm:   "44102d9b9d40b58aa69c945776eb2a4976f07b94a68d6591856e715a18594854",
         intel: "4fb0cf71a8adc599ce7a91e3bf95d2e5302a62ed673a5e55dc7126b44c273308"

  on_arm do
    depends_on :macos
  end
  on_intel do
    depends_on macos: :big_sur
  end

  url "https://github.com/ic8tem/YA-NEC/releases/download/v#{version}/YA-NEC-#{version}-mac-#{arch}.dmg"
  name "YA-NEC"
  desc "NEC-2 wire antenna simulator for radio amateurs"
  homepage "https://github.com/ic8tem/YA-NEC"

  livecheck do
    url :url
    strategy :github_latest
  end

  suite "YA-NEC"

  caveats <<~EOS
    YA-NEC is not notarized by Apple. On first launch macOS may block it:
    open System Settings > Privacy & Security and click "Open Anyway"
    (on older macOS: right-click the app > Open).
    YA-NEC non è notarizzato da Apple. Al primo avvio macOS può bloccarlo:
    Impostazioni di Sistema > Privacy e sicurezza > "Apri comunque"
    (sui macOS più vecchi: clic destro sull'app > Apri).

    Settings and models are kept in /Applications/YA-NEC/data.
    Impostazioni e modelli stanno in /Applications/YA-NEC/data.
  EOS
end
