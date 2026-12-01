cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5277"
  sha256 arm:   "a63e87fb35df467e076148e6c528bb112dc442a974c127fd76e0cef100c58312",
         intel: "49445abc36cabdadce612f115f4f4a908ac6b32b31c8e916c11f13a631578df2"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
