cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6352"
  sha256 arm:   "551992a5ba07b2c840ddd9dbcb7ca0f8b7297183d3d904c64e092f076353c94a",
         intel: "d9938d0c6b0345281e887fe863a7d742748076948f48611fe08c72e048662481"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
