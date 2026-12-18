cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6708"
  sha256 arm:   "8f267b0e7d0fabc7f3d0d529cd31564b225f3a3c19502ced5c210ff2ea4b6be9",
         intel: "42a004cacf8b380171bdd8a90144d7db609b0fabeea74cd222b50555dee010fb"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
