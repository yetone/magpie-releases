cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8237"
  sha256 arm:   "61e97923764c81b5e9cc8d6f54379324353f2f2ba90c8b748a2adc1e91c80737",
         intel: "8859b4f0a410107ffd8c77a481ed867ecf59d3b75fb98b68ff1af7f22c990fcf"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
