cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6636"
  sha256 arm:   "27ba94ae943437fb9450353cf044300f16bd71cf3a243b40fc5bcbc4e4639b9e",
         intel: "b36987f62523cd503ce202bf034323bac0fe0e69abd2b8285abb5262b2053a39"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
