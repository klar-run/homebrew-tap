cask "headroom-cleaner" do
  version "0.1.0"
  sha256 "5d6f249af129741b77cc55b520dfe402affad08fcc820625387d8a80e573435c"

  url "https://github.com/klar-run/headroom/releases/download/v#{version}/Headroom.dmg"
  name "Headroom"
  desc "Cleaner that measures first and can undo what it removes"
  homepage "https://headroom.klar.run/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "Headroom.app"

  zap trash: [
    "~/Library/Application Support/Headroom",
    "~/Library/Caches/ee.qtech.headroom",
    "~/Library/HTTPStorages/ee.qtech.headroom",
    "~/Library/Preferences/ee.qtech.headroom.plist",
    "~/Library/Saved Application State/ee.qtech.headroom.savedState",
  ]
end
