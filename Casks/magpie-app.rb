cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5788"
  sha256 arm:   "21e424d862bf65b112b713b070567708eeaa71f9c35297a19c2cde4d5b1bbb25",
         intel: "abb98282ea9a38b238533da7537aad63ea4ee340a0697035b7d1e02f865cafea"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
