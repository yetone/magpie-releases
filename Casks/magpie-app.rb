cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7627"
  sha256 arm:   "005bd1668b4b241966e77f5e5d815e7ceb0b4fe2f01aa6745d6daa86d4440c08",
         intel: "8681058e4831292e1e492c54f6915a4841606c0a69e0275dc8d02042de970435"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
