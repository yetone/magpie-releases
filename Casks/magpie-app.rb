cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7494"
  sha256 arm:   "416bb69dcddf524a9798bf3b35b047850a1940e5ba92774fa26ca229566b4489",
         intel: "3ea15298ccadbf14ab30721ff61ff8eb0044e7fce7b83b81b1933f0d22507713"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
