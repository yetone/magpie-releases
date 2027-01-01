cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8186"
  sha256 arm:   "6ccf4d735b62260b7fe1674bd75e66338708f43b81362c3853dcb42726b72401",
         intel: "2183e7c3d72f6663827e3724e38be180191131518769ffcd32b2eb05f993cd78"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
