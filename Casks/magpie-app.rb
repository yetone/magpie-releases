cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7639"
  sha256 arm:   "c847f2bac07e1a1a51fa1193319c3a5c7bdb9ca2639c854fc665b2654c0b2946",
         intel: "88d68e6f0f779a5f71a246c8329cb9866cce9df5c5f439d8dade018ed5fd3ff4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
