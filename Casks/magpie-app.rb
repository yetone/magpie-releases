cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6444"
  sha256 arm:   "00ec2f140c83e345c3ba8fc5b0335d6cb9749ffc0dd118f251b2576e6e5d810f",
         intel: "fde0688b5f3fa275600a34eb3420862c46e34e05806d6e6724474f26d63c25fd"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
