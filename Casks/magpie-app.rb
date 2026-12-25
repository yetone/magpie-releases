cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7676"
  sha256 arm:   "d5928c14d692b371f208b8ef63ef36360d9010762f4c1d2b17aeab79a7dee51d",
         intel: "bb89ad9aaaed4dbe7ca8fcd7582fca2942377079a28b698f9302158713bdfb8f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
