cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5531"
  sha256 arm:   "8dc900e9092774b1283289d2fd2a4ad4528260feba5a6fb184186dd0f6f224f2",
         intel: "6f4b627b8b0f707e696dd646598bae22efef243ccf6c360ed076ff72bebf4d8a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
