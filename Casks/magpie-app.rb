cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7519"
  sha256 arm:   "f70d997ee35fc1858add7c0db69b3085bf5cdc4bc8127be71687af47e3c01488",
         intel: "0217d707ee241c21c45b7cba4306118339184009d6b123143f9097d6654b3286"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
