cask "dazzi" do
  arch arm: "arm64"

  version "0.8.3"
  sha256 arm: "220c96f6211ff8f38f00f1129d4a54377be78ed90e9a567ae82cec4d27a3cf1e"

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
end
