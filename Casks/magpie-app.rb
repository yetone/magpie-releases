cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8211"
  sha256 arm:   "51c9c84cfa67d7f6aa9c636b4f05f27e7d866c629beabef16d77a47e34da8121",
         intel: "4ac5ea0038e655f117082b508af228c587646808061cd78dbf04e983d94962cd"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
