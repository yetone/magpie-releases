cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6982"
  sha256 arm:   "eb74560e8c1e3e863427dc9d9e2fff6c1dc566d258e1fd604d5c90e047a6b7f4",
         intel: "1bae2663d5aa39e89dbe9f22491d0e3de9d259044fc4213c5b2a36cf8bd2f9dc"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
