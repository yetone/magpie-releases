cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6927"
  sha256 arm:   "f93412e2e878e53322fb9bba92655c4084745369544142503af5cfeabef98648",
         intel: "60ee087bcfb8333a019c3a7451acca39f77d2cdc7682f0c4c86eee355f53b920"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
