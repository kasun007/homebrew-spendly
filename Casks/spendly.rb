cask "spendly" do
  version "0.1.0"
  sha256 "f05399ca1d567263c9deb02ae65126a8434360b79838b633b4799f4bc3daa062"

  url "https://github.com/kasun007/Spendly/releases/download/v#{version}/Spendly_#{version}_universal.dmg"
  name "Spendly"
  desc "Private, offline-first expense tracker with an Android companion app"
  homepage "https://github.com/kasun007/Spendly"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Spendly.app"

  zap trash: [
    "~/Library/Application Support/com.spendly.app",
    "~/Library/Caches/com.spendly.app",
    "~/Library/Preferences/com.spendly.app.plist",
    "~/Library/Saved Application State/com.spendly.app.savedState",
    "~/Library/WebKit/com.spendly.app",
  ]

  caveats <<~EOS
    Spendly isn't signed with an Apple Developer ID yet, so the first time you open it
    macOS will refuse. Open System Settings › Privacy & Security, click "Open Anyway"
    next to Spendly, then open it again. You only need to do this once per version.
  EOS
end
