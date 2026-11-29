cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5084"
  sha256 arm:   "94b46c1b8dd7139821c6f7cb01fe01001ffc94601d0cb03a87bd308fac9186da",
         intel: "23432f0f80744dc9ebf00af1eb429fc15cb42aa56d0c1e1a27493cbb186dc86b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
