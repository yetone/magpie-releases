cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7340"
  sha256 arm:   "b3db3e66e08700fe65bb6d86002355cafcc3861815a3ea37e92d1e200f3a636c",
         intel: "1cf5efccce8e5a2ba19716678fb1477f217ff2e367b40f09f64dca2fc72b99f8"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
