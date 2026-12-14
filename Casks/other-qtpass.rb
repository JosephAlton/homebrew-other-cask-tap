cask "other-qtpass" do
  version "1.8.5"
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

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/QtPass.app"]
  end

  zap trash: [
    "~/Library/Preferences/org.ijhack.QtPass.plist",
    "~/Library/Saved Application State/org.qtpass.savedState",
  ]

  caveats <<~EOS
    To enable graphical GnuPG passphrase prompts, configure pinentry-mac:
      https://qtpass.org/macos

    Check for an existing pinentry-program setting before changing it.
    This setting affects all applications using the same GnuPG agent.
    Restarting the agent clears its cached passphrases.

    If QtPass cannot find gpg, set its path under Configuration > Programs.

    My experience shows this works well with `gopass` if you prefer that to `pass`.
  EOS
end