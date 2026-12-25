cask "lokstack" do
  version "1.7.0"
  sha256 "84f662c1c76bb8ec1feae537a13fae24306a9a11be7f7d7c5f28ea8ae2734f9e"

  url "https://github.com/tjthouhid/lokstack-app/releases/download/v#{version}/Lokstack-#{version}.dmg"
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
  depends_on macos: :ventura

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
