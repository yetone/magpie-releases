cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7449"
  sha256 arm:   "751aeff0dc180e3d0d9731ade3c5eccaf3f17d4849b64f3763c95c0f8c83e772",
         intel: "0c35d1613490b6253c67be95b2e0365e41664029bf89adc2b0576e5ebba28ab2"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
