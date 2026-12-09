cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5992"
  sha256 arm:   "7a8358961104ee71c2922a063d427cf69fce35bf01cfff18c87fa80237e7696e",
         intel: "2401f171b22df32db26e31ac9110dccda668180868da90413aee4dab655eb429"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
