cask "ledge" do
  version "0.3.0"
  sha256 "0ee70e7812ccda3d14830d07d5857f70854e5a869687d13773fb05f5e541ad90"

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
