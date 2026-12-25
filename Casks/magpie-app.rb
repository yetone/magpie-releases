cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7632"
  sha256 arm:   "f51f1946665525cedf134bb875973ae31294b111ca5614bec45bf3cc765c529f",
         intel: "efd5643adde2291a525ff88c09dcb08b457186a4a02a0b20683c0d2a82de3fa4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
