cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7528"
  sha256 arm:   "359d1b6ec4e99f65e1d9eaebc8814cd7a08eefea60cff9dea246c39d66aa44bd",
         intel: "d8243dd9e878605679f722a95dd6196e15ff08b3860b03b6fed7143d9ca378e4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
