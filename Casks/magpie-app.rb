cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5149"
  sha256 arm:   "b54c6994a8c9f6aeb2bf811a8b3d15d5ffd792685d3ffa8006004813ffba6e03",
         intel: "2a0fc686b1e32628da91ea64ae0b52952009dbb376ce45a42f07b17dc3a49a8b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
