cask "plenty" do
  version "0.3.0"
  sha256 "da84af912fb94e7bf1643a01998540d91dbed056d9c1cac2c9d34e27b40c26d5"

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
