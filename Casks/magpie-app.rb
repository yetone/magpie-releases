cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7275"
  sha256 arm:   "d268ed7a6553732f18007672bade9d217359d23fb67c0ec6ef8dee0bbfcdbd48",
         intel: "2fbce892b2295d8cfc5d72c626c6b73cea264b004f4092874018623481184122"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
