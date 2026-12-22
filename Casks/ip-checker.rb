cask "ip-checker" do
  version "1.0.0"
  sha256 "3cd11892b6f4f2920c36f763c2139c6e90ca6f48cc0478833c8ab0d8a08ecdae"

  url "https://downloads.ipchecker.app/ip-checker-#{version}.zip"
  name "IP Checker"
  desc "Menu bar app that shows your local and external IP addresses"
  homepage "https://ipchecker.app/"

  livecheck do
    url "https://downloads.ipchecker.app/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "IP Checker.app"

  zap trash: [
    "~/Library/Caches/io.tomwilson.IPChecker",
    "~/Library/HTTPStorages/io.tomwilson.IPChecker",
    "~/Library/Preferences/io.tomwilson.IPChecker.plist",
  ]
end
