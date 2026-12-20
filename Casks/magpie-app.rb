cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6935"
  sha256 arm:   "0d8d8cf9da6fe23b439861b3e09acb3560a9a7704af64629755bfdb2ed1fb017",
         intel: "a028d1fd1d640ca59698dd329c1c0080e364abe2bea3ad9002aa5a3f86f8b1de"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
