cask "ya-prop" do
  arch arm: "apple-silicon", intel: "intel"

  version "1.3.1"
  sha256 arm:   "8e3aa018fc9cfbec15a78db4cedf932a90607d9b5abbdecaa0a642525b3472ef",
         intel: "740b82b4f0d98b72c0cfe61e5ebb387e311e303f3a74354a08d922c152411f22"

  url "https://github.com/ic8tem/ya-prop/releases/download/v#{version}/YA-PROP-#{version}-mac-#{arch}-app.zip"
  name "YA-PROP"
  desc "HF propagation maps from your station, computed with VOACAP"
  homepage "https://github.com/ic8tem/ya-prop"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "YA-PROP.app", target: "YA-PROP/YA-PROP.app"

  zap trash: "/Applications/YA-PROP"

  caveats <<~EOS
    YA-PROP is not notarized by Apple. On first launch macOS may block it:
    open System Settings > Privacy & Security and click "Open Anyway".
    YA-PROP non è notarizzato da Apple. Al primo avvio macOS può bloccarlo:
    Impostazioni di Sistema > Privacy e sicurezza > "Apri comunque".

    Settings (YA-PROP.ini) and the Dati folder are kept in /Applications/YA-PROP.
    Impostazioni (YA-PROP.ini) e cartella Dati stanno in /Applications/YA-PROP.
  EOS
end
