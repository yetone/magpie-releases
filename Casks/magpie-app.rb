cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5682"
  sha256 arm:   "288d5d73bd0b4ca13c7a093c819c24af595b5b3de994794a0104304ad9e7fb86",
         intel: "73f0e76b31e5e99288a642bfa76e87e632dac20ffcb20c0e8e3e14e1f5800633"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
