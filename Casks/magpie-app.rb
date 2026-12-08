cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5963"
  sha256 arm:   "18bcdd4ae82765090d7b1fb480326c754a75e94fa9446ccf60183fb7d961ad62",
         intel: "4ff0e140ac3d2c4e8de93e1798e0d17019e004e3224e6670f0a9c04519b12b4f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
