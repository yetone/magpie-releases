cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7783"
  sha256 arm:   "f0cb71855386d5ff0f7a8babec4347f637aceff3025e4d44cb11079446104b4a",
         intel: "69551ad6989433e7231b20de925b513c5d92e1689116b7057d4fd6124201e257"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
