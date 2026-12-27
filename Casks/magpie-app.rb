cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7803"
  sha256 arm:   "47398f07b80624399bc8e7efcf383ffe16aab28644e4491f663bbb87251adc51",
         intel: "c0314925625a51b29e914df4f09182ced86171d3c58c23077e72d76c0ef56119"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
