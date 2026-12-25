cask "ya-prop" do
  arch arm: "apple-silicon", intel: "intel"

  version "1.2.6"
  sha256 arm:   "ea10287c55e03301bd80ec812a311068e1125adc340d44661d2f9e570f754395",
         intel: "71f63349dc65632f84ed6c898db3bac65646962fcdd22a0ee2adcda1685403cf"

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
