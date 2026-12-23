cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7185"
  sha256 arm:   "8a697dc48e78c8b7eb248ee4db7eb6bc9b81c7dfb8bb354f66ecc42fd7449a62",
         intel: "7f89a6948be1c2a82b2f819169cbb6852d78633acfbf9cfeec094783137e2dd7"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
