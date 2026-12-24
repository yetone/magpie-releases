cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7492"
  sha256 arm:   "6d60e0c08abb9e58fa5073e2cdf12de5b79986cfab67e4e16f69fe7ecc6aa8e2",
         intel: "3324ff261be6e64628bb9d1abbc5df19709dcb84931c54d1a0a7b9ae1e8595c4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
