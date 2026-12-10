cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6124"
  sha256 arm:   "d5807c072c53d8d550e998ebab8071cb996efd9299c0dabcd5b5463f3272c822",
         intel: "72d500d1a5522b2ccc50fe8ef26a1cc2a82ed1e32cdb2a9508243b56864322ad"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
