cask "qtpass" do
  version "1.7.0"
  sha256 :no_check

  url "https://github.com/IJHack/qtpass/releases/download/v#{version}/qtpass-#{version}.dmg"
  name "QtPass"
  desc "Multi-platform GUI for pass, the standard unix password manager"
  homepage "https://qtpass.org/"

  livecheck do
    url :url
    strategy :github_latest
  end

#   disable! date: "2026-09-01", because: :fails_gatekeeper_check

  depends_on macos: :monterey
  depends_on formula: "gnupg"
  depends_on formula: "pinentry-mac"


  app "QtPass.app"

  zap trash: [
    "~/Library/Preferences/org.ijhack.QtPass.plist",
    "~/Library/Saved Application State/org.qtpass.savedState",
  ]
end