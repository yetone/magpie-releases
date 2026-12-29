cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7990"
  sha256 arm:   "7c0b4b35a5e4ed2d5054f913bd0f6ec373fbd02b0f3fcfbdf26c5b1b43964642",
         intel: "ecb198a292d9c283c3514cb13acae516fe3c139e854dd28da6501eb49bddbf65"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
