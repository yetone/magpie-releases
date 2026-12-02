cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5381"
  sha256 arm:   "685e27ab835e0b743c5fd312862f8a257e5f9db78a4d011b0fd0a5b0b10f6050",
         intel: "3a797ce64c39b945a4ad99c98193ecc24b4fbdbe09dd1d16a6c02d664dbe150b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
