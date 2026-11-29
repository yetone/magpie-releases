cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5069"
  sha256 arm:   "12a42f72368892f8f065b78c99b91de21a573abc4915de737a4c4a6618fe54a3",
         intel: "e6270bf55641e211c1f81d7f3486f6d85c9e7ed548a8efdf9d2d8c92d9533eeb"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
