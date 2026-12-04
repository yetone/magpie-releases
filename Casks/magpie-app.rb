cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5585"
  sha256 arm:   "ae18bcc038a41a628ad25ce795d301b33556877dc6f7955f685a38d702469651",
         intel: "53a27fe715f0c94bf4ae91bd7f9b7b921f0ecf77adcc587257127faa927aef12"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
