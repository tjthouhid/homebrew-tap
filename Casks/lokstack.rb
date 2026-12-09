cask "lokstack" do
  version "1.6.0"
  sha256 "07de5c935f73abc2280ba484eb45fe10f138fe78fb380fbaa96dbd676491abbe"

  url "https://github.com/tjthouhid/lokstack-app/releases/download/v#{version}/Lokstack-#{version}.dmg",
      verified: "github.com/tjthouhid/lokstack-app/"
  name "Lokstack"
  desc "See and control every local dev project: processes, ports, databases, Docker"
  homepage "https://lokstack.app/"

  livecheck do
    url "https://lokstack.app/downloads/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on macos: ">= :ventura"

  app "Lokstack.app"

  uninstall quit: "com.thecreativex.lokstack"

  zap trash: [
    "~/.lokstack",
    "~/Library/Caches/com.thecreativex.lokstack",
    "~/Library/HTTPStorages/com.thecreativex.lokstack",
    "~/Library/Preferences/com.thecreativex.lokstack.plist",
    "~/Library/Saved Application State/com.thecreativex.lokstack.savedState",
    "~/Library/WebKit/com.thecreativex.lokstack",
  ]
end
