cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6933"
  sha256 arm:   "48de7858a89810ad34d2a773678f7defb2332e5177fef3053cc9daba95cf57db",
         intel: "b2795f197cda5468cb85cbf76abaa879edab2212fc85d7e68d57a14504898a3b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
