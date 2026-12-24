cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7401"
  sha256 arm:   "eaa9bd361ae886be0aba482cd8e9fef1044fd7bbbb454703e9eaeb91920e3b48",
         intel: "477c73dd44a9916d3163aa69ee030786798334f3917e4a9c4956b8b6535c0a04"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
