cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7385"
  sha256 arm:   "783a82d760123b4b28bdf331b1d7718922a450c273fe3adf09e988e59a6a58e2",
         intel: "20c134fe900099d79847da03154bf669834122ef07c5ca9433f9892c31d5bd4f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
