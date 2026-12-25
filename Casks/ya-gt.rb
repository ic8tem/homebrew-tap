cask "ya-gt" do
  arch arm: "apple-silicon", intel: "intel"

  version "1.4.2"
  sha256 arm:   "5196a5c25235722c25b79132c33c8fc2f7c34cb9d8264202d51aa20cd6122f6f",
         intel: "6a7ae122f7948d209c58354583d3efb7fa66c6ba343636e0fca479ca3736c716"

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
