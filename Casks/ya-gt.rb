cask "ya-gt" do
  arch arm: "apple-silicon", intel: "intel"

  version "1.6.1"
  sha256 arm:   "c4dbf806d2eba242b6346c9cb566a3ba07336d8a49bf93aa495a6ba5e9ac866c",
         intel: "3414a8d39dca97bf6ec5ce5df0644e07045e4a3f2a9cf1692a45203521595963"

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
