cask "ya-gt" do
  arch arm: "apple-silicon", intel: "intel"

  version "1.5.0"
  sha256 arm:   "80121464a484add08bf2170e65f5d77fad9c936a2b16fd9c08dcbc64f5cae5cb",
         intel: "d585f371c0e22f791554e2ccd1b5fc2ab1f23fb852be5a7eadbad9fb2232690f"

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
