cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6263"
  sha256 arm:   "242a96385f1c33996e70c0f4737609a36bb977b46274ec1ae74f0e81e4e2d7e7",
         intel: "f94dafe27caf43031a3db47e9de0f7fadcf9f06e7606c15e36747a5009f377b3"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
