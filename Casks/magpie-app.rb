cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5933"
  sha256 arm:   "54dd7a8afad23d8c8432c9fa42e101ca16e0e4117dd759bc5389365acc3c6093",
         intel: "cf7a14b90d59e3fcfed72186f06dde78a36d351c5100d78f1e4047665d36922a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
