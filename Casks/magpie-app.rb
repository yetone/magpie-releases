cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7067"
  sha256 arm:   "23b6379cd256b4f55d16d61ca06988f03e654ee69d772200928269f9aade8566",
         intel: "1fd0b1039ac650c3defa7eed8275ee29b347fd57c8fd6a732ef4d91e86150017"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
