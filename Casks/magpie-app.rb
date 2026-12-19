cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6810"
  sha256 arm:   "348615fa8a87927f03d2c658c6765b461771af22bf7427a87c697d38ac37ac4c",
         intel: "38dbab8dd6b5eeb3722ef1dae25775e1078923a370870465ebe757bb225847fe"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
