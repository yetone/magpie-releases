cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6920"
  sha256 arm:   "449cc59c9d1d031f7856656eb1acc28279d2bdddf73fee574343403d6fba7958",
         intel: "906b31fb2c9b31a13e8312a113c046a997cc3c1ebce3b7108bb4de611a8cb69f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
