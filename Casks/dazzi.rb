cask "dazzi" do
  arch arm: "arm64"

  version "0.8.2"
  sha256 arm: "7c18cd54a4b0e54b1a1f0979eadbd57f215bd5c82ae48d19d2052a971a6d72a4"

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
