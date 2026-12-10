cask "ya-ms" do
  arch arm: "apple-silicon", intel: "intel"

  version "1.8.34"
  sha256 arm:   "413ec267afef5fa2dda859b05aa87e2a0523f9c9d7a2c4563cc85092c1c15f79",
         intel: "25a1c87e602875feadde18f4a82768d3e81be5f81fde971784dae1065f17ed9e"

  url "https://github.com/ic8tem/YA-MS/releases/download/v#{version}/YA-MS-#{version}-mac-#{arch}-app.zip"
  name "YA-MS"
  desc "Meteor shower efficiency for amateur radio meteor scatter"
  homepage "https://github.com/ic8tem/YA-MS"

  livecheck do
    url :url
    strategy :github_latest
  end

  # YA-MS si aggiorna da solo da GitHub (pulsante Aggiornamenti e controllo automatico)
  auto_updates true
  depends_on macos: :big_sur

  app "YA-MS.app", target: "YA-MS/YA-MS.app"

  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/YA-MS/YA-MS.app"]
  end

  zap trash: "/Applications/YA-MS"

  caveats <<~EOS
    YA-MS is not notarized by Apple. If macOS blocks the first launch:
    open System Settings > Privacy & Security and click "Open Anyway".
    YA-MS non è notarizzato da Apple. Se macOS blocca il primo avvio:
    Impostazioni di Sistema > Privacy e sicurezza > "Apri comunque".

    Settings and data are kept in /Applications/YA-MS/data.
    Impostazioni e dati stanno in /Applications/YA-MS/data.
  EOS
end
