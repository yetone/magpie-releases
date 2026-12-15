cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6569"
  sha256 arm:   "799498e55dcbaea43cdb157762d0f98b8a5e7139d6c8b3401f36f982c5af6097",
         intel: "a411f9d7d6d1d33538348f30f4e7e20ed8603a11c3912c6ebb37dd7f6572cfbc"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
