cask "plenty" do
  version "0.3.1"
  sha256 "71c1d216c00ccdfae1d8082295a1da81b966e94d25f7f0137fdefe9223cbb2fa"

  url "https://github.com/klar-run/plenty/releases/download/v#{version}/Plenty.dmg"
  name "Plenty"
  desc "Cleaner that measures first and can undo what it removes"
  homepage "https://plenty.klar.run/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Plenty.app"

  zap trash: [
    "~/Library/Application Support/Plenty",
    "~/Library/Caches/ee.qtech.plenty",
    "~/Library/HTTPStorages/ee.qtech.plenty",
    "~/Library/Preferences/ee.qtech.plenty.plist",
    "~/Library/Saved Application State/ee.qtech.plenty.savedState",
  ]
end
