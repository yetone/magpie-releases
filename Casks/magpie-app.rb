cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6412"
  sha256 arm:   "8a1e29473c3155947c009baa96208e8d2b17fd5262a31684bae95b02f08646f3",
         intel: "4d8dd2c8bee91f527f2f13c2fcbee43ea68087c220070c883867d76e03bf323e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
