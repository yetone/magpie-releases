cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5345"
  sha256 arm:   "5bdfde0ee04e9647eafaf7f141dc928aa542e279eccc5b46bbca10d55713871e",
         intel: "e2e10193cf53cb2b690d1a9f2ebbd3a919e34f19bf2976f187fcafb34eaaa463"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
