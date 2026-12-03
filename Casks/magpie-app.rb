cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5494"
  sha256 arm:   "2ddca67bf905b593326d2f8a9e16a7b4c6612d8e99eccfd3679054ef742acf89",
         intel: "2298afc1adc5dbb93e363d692e32b1b64aa96b487a5e4d4d73399e38594d33f0"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
