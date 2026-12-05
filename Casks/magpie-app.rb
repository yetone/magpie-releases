cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5714"
  sha256 arm:   "c883ef42c5340abc3eda3c21687c5fe2d80999b02b32ba08257d2633e21ba71b",
         intel: "5386fda49697bdf4014a4354220ffac2635b85783c05b5d7d1ad3a99b7c739b3"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
