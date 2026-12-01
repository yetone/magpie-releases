cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5257"
  sha256 arm:   "33d91c6f8743ac2b02c4fae9298d192dcd59096f8453efc1a8f3fc4d87760972",
         intel: "19cb90c644ae2418c5bc2fc3bc4e73b56d07bb820e9093a708f5e6d08656c2ef"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
