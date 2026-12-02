cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5447"
  sha256 arm:   "9d3cc0c154588da2d6eac65fecfc68f8d7bf1626fbbc2922c437aa7bdea9c8c1",
         intel: "da43dedf03114c24dd622db67126c67bc5a18fc93a61b16957e2a6947530e869"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
