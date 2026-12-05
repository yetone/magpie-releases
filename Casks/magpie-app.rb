cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5748"
  sha256 arm:   "7926cb21ddf64c65d3c6c5ae45bcbc1bf160d92e211f97aca9bcb3a95463ab0a",
         intel: "d7982b96069e0d72705bc35226d31185da70af589288ae3df9edd7cfe2207057"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
