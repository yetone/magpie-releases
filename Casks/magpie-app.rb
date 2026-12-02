cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5394"
  sha256 arm:   "68a5dd7f69cbec930fc4104d2f5ed2ad7e900fe28b92c110ba05fa8b55c18675",
         intel: "0c3aa7a9fe1306caa2ad05e8b5e8a0195c5a6b120249e81bc9585e5de0538d46"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
