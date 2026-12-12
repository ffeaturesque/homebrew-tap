cask "grumlin" do
  version "1.2"
  sha256 "1bb9bccb52ede81940d56745619c304800d451b6cd2a8d806a4355fb36745e6a"

  url "https://github.com/ffeaturesque/grumlin/releases/download/v#{version}/Grumlin-#{version}.dmg"
  name "Grumlin"
  desc "Menu bar gremlin that keeps the computer awake"
  homepage "https://github.com/ffeaturesque/grumlin"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "Grumlin.app"
  binary "#{appdir}/Grumlin.app/Contents/Resources/grumlin"

  zap trash: [
    "~/Library/Caches/com.featuresque.grumlin",
    "~/Library/HTTPStorages/com.featuresque.grumlin",
    "~/Library/Preferences/com.featuresque.grumlin.plist",
  ]
end
