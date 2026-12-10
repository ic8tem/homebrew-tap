cask "ya-nec" do
  arch arm: "apple-silicon", intel: "intel"

  version "1.11.2"
  sha256 arm:   "9e48e8dd37e63a05576d5c5b5b28713fae3f1da90de9b7501a9cd1bf2b3766a8",
         intel: "9453ffcee17e0ff1cfbe5d310eaceed63cc6209f701ea13520561277dbb74e8f"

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
