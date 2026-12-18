cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6661"
  sha256 arm:   "7868ed3709b7da9aeb95df5ca96cc0005a51f35b76b72a332b1bfb4fe422d74d",
         intel: "891a08ee1fe42182240957780fbf471733e93a92799c64f3a1a4d9dc42ad0fe5"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
