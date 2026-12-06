cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5819"
  sha256 arm:   "6b7f8353a4493760787f2fde8958b498de22961eb2161e7ee13d84d123ede0a9",
         intel: "d337e31d64c94ef01f4e15c1c17a7fd0a7978398cebfbecab7fcb3e90a9830b4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
