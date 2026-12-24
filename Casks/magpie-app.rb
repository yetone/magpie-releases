cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7527"
  sha256 arm:   "a453145c282b88b7da69a54c34f29b20847847385c031650af7d97fa4b3943c8",
         intel: "c278738eed7c9c617deb9c84723845b28aef6ec82e67bef18794e2626a930ecf"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
