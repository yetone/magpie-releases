cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6842"
  sha256 arm:   "8ffdf24195c6a1cc0c677b9d6284ac6956001fe2953c9b739b1a50dcccf07fe8",
         intel: "840c2c76613ffba632514ac40f5b28bc12945c55d369073ee412fb967630dede"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
