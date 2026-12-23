cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7194"
  sha256 arm:   "f393c29bd03da1ff54b3f2a99cc45a6babf1171e3428e1dbeb30f58697c5a94d",
         intel: "1884c977d0e285fe52183de65b331a00237bc82607edd6dc015356c27140ff01"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
