cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7680"
  sha256 arm:   "f528cc0595bc9327ccd9aef19b6de3f60f71cb97577189b0a581933025d32423",
         intel: "255db511a84ff23052c198e12213cc0a229495753d82402f314ed86a7f52fa22"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
