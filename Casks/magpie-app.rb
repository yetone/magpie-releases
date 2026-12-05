cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5727"
  sha256 arm:   "339affab424ca61ff8ad440333df80b85ccb2e5ab3d614cb85b4d536b42f7367",
         intel: "79f9f1c2b8e9f4ff41dc2e00dd804a0948f7ad831508b81fbe06a582f7fdf5d6"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
