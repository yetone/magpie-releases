cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7622"
  sha256 arm:   "478ed6a716d53284d00a4456094749815f670a333f777850facb0a5c438f50d1",
         intel: "6e81234edc7168046c9c03d051fd01a273277b6090c6927d595ad0039356cfbb"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
