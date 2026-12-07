cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5864"
  sha256 arm:   "e08362b0e6143681869d7c1d09007c6cf96d828eeb9b702df6f8f838f252a324",
         intel: "15d9626c0b3917ed7e72182e6c11e188646f2dcc25ea78065cff6c1a91b84256"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
