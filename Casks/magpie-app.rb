cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8009"
  sha256 arm:   "3a477ea2996d64c05a39b47d743f5432963bf233e56d47daf78223c6b5ef4435",
         intel: "b4ad754c79acf777069629b1d0542972a5fa4c880c21f32361f70ffdaad57451"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
