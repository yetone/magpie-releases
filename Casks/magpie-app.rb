cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7301"
  sha256 arm:   "e0a1cd0f5ae702a72dc3f80e8a324b84ebd32336db7fceb5e781e6d363cd266c",
         intel: "ad27cd50871d15ccf02050c345bf42205d7a34a3714aa9e09b1c52c4cc70b373"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
