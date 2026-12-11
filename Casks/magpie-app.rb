cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6197"
  sha256 arm:   "bb3fdc8d8311759f970ac4f2d981fba6de11e4a492c5ce779784ceff7e115522",
         intel: "53061e08adc6677e615446b5f23be70ff98be6927ffda07b8581fb5ced16c371"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
