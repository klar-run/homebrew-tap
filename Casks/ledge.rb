cask "ledge" do
  version "0.3.2"
  sha256 "5a39f7d8ed31c7f51e8dd6b4909ca1c5026177a0a1fabe943a9a2887800f0828"

  url "https://github.com/klar-run/ledge/releases/download/v#{version}/Ledge.dmg"
  name "Ledge"
  desc "Notch panel for developers with AI, clipboard dev tools and a focus timer"
  homepage "https://ledge.klar.run/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Ledge.app"

  uninstall quit: "ee.qtech.ledge"

  zap trash: [
    "~/Library/Caches/ee.qtech.ledge",
    "~/Library/HTTPStorages/ee.qtech.ledge",
    "~/Library/Logs/Ledge.log",
    "~/Library/Preferences/ee.qtech.ledge.plist",
  ]
end
