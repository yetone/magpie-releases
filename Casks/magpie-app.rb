cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5364"
  sha256 arm:   "9628db362e8047dd96989b8a1051f68b0dc8bc9399e96844cf722ba720bbaf85",
         intel: "977f79ed5843353e5b9f26f21f804f7f4c0f1951d1b033167e72b2607e8a7f9e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
