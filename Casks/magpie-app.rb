cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5169"
  sha256 arm:   "68661d22609624e6252186b0cff0c577da9ef0b5cf2a61cd38a01c253bada0b6",
         intel: "249ae7e67fe9ddb47af8b0883bc9723c9cec6308f13232a418727da94de72570"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
