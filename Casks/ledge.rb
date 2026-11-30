cask "ledge" do
  version "0.3.1"
  sha256 "e5a0514e78f84f345634b7366f1d7cd1ff15fff389010e66f1585b61de72c5a3"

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
