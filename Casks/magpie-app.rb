cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6778"
  sha256 arm:   "49343cc625d4822b04bd9b518453bf405c878b16695bb07f225c21150b2ded00",
         intel: "2bbe510697c06df5c3084c0cca5bce19f056c058ccb3ec3a26b26c7f05f64bf0"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
