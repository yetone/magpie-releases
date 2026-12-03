cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5455"
  sha256 arm:   "9d7865549e05c79caae4cfb28dcad2f7db46530b8deec4fdddc08517a1707bed",
         intel: "34bea9c2489bcec7701a0dcfe8613ad30fbdb61b8abe722209f34f8e3368a200"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
