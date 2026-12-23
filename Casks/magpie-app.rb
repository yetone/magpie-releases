cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7177"
  sha256 arm:   "328c8b661159dc3d7092b85b82239d3a747cf6ac81c002d4c54cb43b5b63ba4f",
         intel: "8b22b1aad42c00af70060cb5adeff20d0b026f4fd4954634562218728d30d6f9"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
