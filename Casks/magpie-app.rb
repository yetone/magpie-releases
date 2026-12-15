cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6494"
  sha256 arm:   "44c9c7d72f738e5139f8cdd679e4be80a66c876fec42640b1e7cadebb09e61b0",
         intel: "b239517e8a97c799f91083c9f32af66406eb742ea05a212b84b15beca4a8f6f6"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
