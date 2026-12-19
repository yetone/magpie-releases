cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6711"
  sha256 arm:   "2b2097fe066f3fde4bea4b8d06a978db6b8b0f9c6b47fd58e52c20d9610f38fc",
         intel: "8d18b5a9682bbfc7892dba01e4c84245475bca34ec389f29059b18708140ee58"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
