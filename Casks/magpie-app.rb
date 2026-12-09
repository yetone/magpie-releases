cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6005"
  sha256 arm:   "16d82fff528e52434213859a2f3966bce9c2a6b435247b27deb7126ec6ce0c2d",
         intel: "f25e4d301470f937c083a4ee607c5b6b33641456d052c976dac8ec555457bbee"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
