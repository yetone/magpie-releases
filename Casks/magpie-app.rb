cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5085"
  sha256 arm:   "b2a19da172ff1f64b70f3d09ae35a3b6c35d39b26d32cfd33dac3cde66474ae9",
         intel: "0138a5e62aa1934457ce8cb78a47caf280c559b7f5622552e4ec3541de40c0e0"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
