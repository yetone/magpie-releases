cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7955"
  sha256 arm:   "2064f9bf0c9a19b9fcfb366c615afee7d4ae160185381423b6dcaf3b0422b079",
         intel: "f710677964095591dab9e5befccc3f667320a134465813210a5b4e28b17de65f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
