cask "plenty" do
  version "0.2.0"
  sha256 "292ffcb1cc920d24dd1e4098ea13cbd3dd740b1777f8c6d32913b61676617dd0"

  url "https://github.com/klar-run/plenty/releases/download/v#{version}/Plenty.dmg"
  name "Plenty"
  desc "Cleaner that measures first and can undo what it removes"
  homepage "https://plenty.klar.run/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "Plenty.app"

  zap trash: [
    "~/Library/Application Support/Plenty",
    "~/Library/Caches/ee.qtech.plenty",
    "~/Library/HTTPStorages/ee.qtech.plenty",
    "~/Library/Preferences/ee.qtech.plenty.plist",
    "~/Library/Saved Application State/ee.qtech.plenty.savedState",
  ]
end
