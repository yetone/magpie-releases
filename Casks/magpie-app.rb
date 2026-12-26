cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7728"
  sha256 arm:   "f96c2f09a5d84d54425032846dd52e6a9a02267364a879e4f92e4eb25241c30e",
         intel: "5b64b9d8abf3c17e3d1d8c9e14f980fd77e0fb551f47d762bc25c8106e4c6fb5"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
