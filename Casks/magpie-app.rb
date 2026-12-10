cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6102"
  sha256 arm:   "e68ee0255ca5acecea1a61acd5ddc62547818a971338efd5fed42e72f1402b89",
         intel: "3c5b180ed395d524abe15c5c9b23727bc07dd037d503aef2062af3c0443dd0cc"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
