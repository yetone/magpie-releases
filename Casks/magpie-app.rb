cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6353"
  sha256 arm:   "eb40dbbcbe7076586762da097752632bcf0b3ecf1548e5a82641c267917f60c7",
         intel: "b8243e307885e9cc620d28277ee8763923bb730845b4a83a2c955db173bc0cd6"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
