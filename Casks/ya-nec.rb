cask "ya-nec" do
  arch arm: "apple-silicon", intel: "intel"

  version "1.11.3"
  sha256 arm:   "917269cfc58b4a7b2ecbe0ccfa551297e9d2de3f317739bc0d69d019413866ee",
         intel: "0fc2ee2b4eda11cbbcdd1ddb17c092b5f03121f5265eccedda18a924af8cd09a"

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
