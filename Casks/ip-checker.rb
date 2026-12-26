cask "ip-checker" do
  version "1.1.0"
  sha256 "b09977b69ff1bd09686bc3ce3de5eb9b3ac349e56a38311e2a841e5c5e248530"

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
