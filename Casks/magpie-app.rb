cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8108"
  sha256 arm:   "d119431c490483776f090949d66d1f3d5f4034bed73a53f8f19cc7896a677d13",
         intel: "3ea74f8358be1efdb3bf255f8e20c017e30da721e2e57b804a1193fd7999c06a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
