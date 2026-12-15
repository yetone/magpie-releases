cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6530"
  sha256 arm:   "269d17afd935345e16fa3ce888ba46acf5cf5e426eaf07a5a8bd7b0ea20b3ccc",
         intel: "9a80ae55507543b20620d41cfbbfa0bfc2dda7bc591d692eb5d3f99b5174baf8"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
