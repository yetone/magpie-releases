cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6301"
  sha256 arm:   "dabe49ecc9bee6e8324d444e0bba27437eba4c4c7844c95a112a376225578a86",
         intel: "f221baa4157f05127198de9fca2d1f4a258ab76e0eec17d665a65c99f57d3a34"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
