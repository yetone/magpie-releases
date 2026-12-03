cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5491"
  sha256 arm:   "cce48b1d95640acd06afaff90ecd51051e8aa1b7ff39bc278e813dfc94f09649",
         intel: "f62e825045c60ce0c0f68a67ab1f7e44c83b673cba7453cb6b842909b147fdf3"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
