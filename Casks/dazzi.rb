cask "dazzi" do
  arch arm: "arm64"

  version "0.10.5"
  sha256 arm: "fbf9f37b2ea59dcd68c7ce69999ccbf522435f0e0bd7f112064d9d6a61c460b1"

  url "https://dl.nomadamas.org/v#{version}/Dazzi-#{version}-#{arch}.dmg",
      verified: "dl.nomadamas.org/"
  name "Dazzi"
  desc "Local-first Finder with AI search over your files, powered by AutoRAG"
  homepage "https://dazziapp.com"

  livecheck do
    url "https://dl.nomadamas.org/latest/latest-mac.yml"
    strategy :electron_builder
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Dazzi.app"
  binary "#{appdir}/Dazzi.app/Contents/Resources/bin/dazzi"

  uninstall quit:      "com.autorag.app",
            launchctl: [
              "com.autorag.app.refresh",
              "com.autorag.automate",
            ]

  zap trash: [
    "~/.autorag",
    "~/.cache/im-not-llm",
    "~/.cache/minsync",
    "~/Library/Application Support/@autorag/app",
    "~/Library/Application Support/Dazzi",
    "~/Library/Caches/@autorag/app",
    "~/Library/Caches/Dazzi",
    "~/Library/Caches/com.autorag.app",
    "~/Library/Caches/com.autorag.app.ShipIt",
    "~/Library/HTTPStorages/com.autorag.app",
    "~/Library/Logs/@autorag/app",
    "~/Library/Logs/Dazzi",
    "~/Library/Preferences/com.autorag.app.plist",
    "~/Library/Saved Application State/com.autorag.app.savedState",
    "~/Library/WebKit/com.autorag.app",
  ]
end
