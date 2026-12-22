cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7122"
  sha256 arm:   "eec2663c5a65ae71567a704e784d0c22c35e9144b721ce154a22e85a5d861a0e",
         intel: "4e77fd082069729d68e1ad181e733c29432f4a9f2a45ecf0dee2f87a480fff42"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
