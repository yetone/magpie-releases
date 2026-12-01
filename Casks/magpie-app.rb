cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5269"
  sha256 arm:   "1962765c0822fe7e47d483192995c7073915b7da26ad0b98a2a5b39440ed651e",
         intel: "7a9b7136a9edb1e0ab8fd970a349cb71ea343410d6321e06ba5a3bba572f3e15"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
