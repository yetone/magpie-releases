cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6449"
  sha256 arm:   "bd4da6090a4af5be08fa27eae4c0c8de64ecd832e063778f1cb89958e6c5e902",
         intel: "865a2f0dd1fc4d4a00454d580774978318cb0543572a9e37ea01f46e37537369"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
