cask "ya-nec" do
  arch arm: "apple-silicon", intel: "intel"

  version "1.13.0"
  sha256 arm:   "79f1240611266dbb98c61673c85ca28537bf1297e9129db7cab01514bd757d2c",
         intel: "1f63fa4331f063af069f39e5e2da4ab75d97962db0cf5ab1e7e5b8e2a2d842b7"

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
