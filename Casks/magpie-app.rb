cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5148"
  sha256 arm:   "ceca070abeaf2bb42633c4650db4ad8b31dec40b310ab465301b4a01683c324c",
         intel: "183ca1a999cd9903e98239bd20993433395127776d079539e46ebe910c4cf60c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
