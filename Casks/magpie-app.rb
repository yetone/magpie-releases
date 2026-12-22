cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7069"
  sha256 arm:   "098bf0d0c07e1c57ac0b8735cc0ff163e9761a6e661a43e195a866875df71f9e",
         intel: "33d8026d1ee24780e466ce8bb5bcc8211649292adb725ee7afedb5e81ba83468"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
