cask "lokstack" do
  version "1.6.1"
  sha256 "46e56416cd59e1c51c193c89f1d330dd6d32da1bf1f5a5a85c6200ba030744da"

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
