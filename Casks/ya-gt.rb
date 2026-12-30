cask "ya-gt" do
  arch arm: "apple-silicon", intel: "intel"

  version "1.6.0"
  sha256 arm:   "4c798fd39bf8d31c784f5f91dae973bc76e4eabce34d1cf15be7cec94aa8150e",
         intel: "f26ad3504f2a0b7ae958caa6ff19a4b7dfc9bf8948b316e52564ca37c8a3cc35"

  url "https://github.com/ic8tem/ya-gt/releases/download/v#{version}/YA-GT-#{version}-mac-#{arch}-app.zip"
  name "YA-GT"
  desc "Spot map of a callsign with VOACAP propagation for radio amateurs"
  homepage "https://github.com/ic8tem/ya-gt"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "YA-GT.app", target: "YA-GT/YA-GT.app"

  zap trash: "/Applications/YA-GT"

  caveats <<~EOS
    YA-GT is not notarized by Apple. On first launch macOS may block it:
    open System Settings > Privacy & Security and click "Open Anyway".
    YA-GT non è notarizzato da Apple. Al primo avvio macOS può bloccarlo:
    Impostazioni di Sistema > Privacy e sicurezza > "Apri comunque".

    Settings (YA-GT.ini) and the Dati folder are kept in /Applications/YA-GT.
    Impostazioni (YA-GT.ini) e cartella Dati stanno in /Applications/YA-GT.
  EOS
end
