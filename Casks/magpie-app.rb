cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8055"
  sha256 arm:   "6d97d5511fade4577b8098bac39451f58c6e2d5ed7a0275863f894bb99168b91",
         intel: "d07fe3ee91f2bc54f3e30550513461442b3f64ad4ba7ef6be844c7527a560ecb"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
