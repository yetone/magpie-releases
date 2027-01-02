cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8243"
  sha256 arm:   "57542113cca88ccc798b2c7259f6160bb3ba66b73c5475c26c62fae3492fa2e8",
         intel: "7e26403600dd747d03e7220c3fdf35228ff997c207c8f7d5982b36417c626006"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
