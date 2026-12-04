cask "ya-nec" do
  arch arm: "apple-silicon", intel: "intel"

  version "1.10.4"
  sha256 arm:   "d421851d32ba640e6cc3d6dd2e7e715b5ef839a6d9905adc405054408bdabe8e",
         intel: "83580f1563bb1abf546180a6f01838530f4d19d2a07d116255e2971ace24b28d"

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
