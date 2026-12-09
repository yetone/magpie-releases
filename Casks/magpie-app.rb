cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6021"
  sha256 arm:   "59fcd2d5a7d628dd900f5db06009a1755cadb5d932ef59c2f91ac9d66ccca2e5",
         intel: "c8f4e7afd1fddb7db62c435a2378ba9bc4152885a3613a60d86dddfbd7ef0ac1"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
