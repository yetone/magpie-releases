cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5853"
  sha256 arm:   "239c9688be1382e901624162236b6f6daac836330e71364180f4384433766d0b",
         intel: "5f42f0e9d4bd4c0898447600b34c2cb723095095f127006d5d446f785f30cd7e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
