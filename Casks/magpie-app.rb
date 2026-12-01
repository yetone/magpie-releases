cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5241"
  sha256 arm:   "dea48b3b5a798667d28ff90d085dcd2849d77ba479d88077c86d1fd0250c92e5",
         intel: "00f09f4ca8303dc8d32a37912d043e30694a0d771f86f321fd2678bdc1ac4239"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
