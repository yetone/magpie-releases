cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6280"
  sha256 arm:   "1db2c3acace872552f7ac228eadac76677c0a76e5f5d46a0da3717c994e9f0d9",
         intel: "31909d45fe821780320a27a5af27974c8078793742cfb672dfff66f7a66bfe18"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
