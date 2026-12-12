cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6322"
  sha256 arm:   "6d411a295c976b3229c3571401fbd729d26716848967b1232a32f2912012dcaf",
         intel: "9eb416defbb9077adabf02a511919f882e9aef2dbfbe972574b990c231dbbf21"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
