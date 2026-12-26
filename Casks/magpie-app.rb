cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7709"
  sha256 arm:   "4a2fa22712ade088ad5465ca3b10da5458809344980bfd2ebf2c7674dfc14e96",
         intel: "441c859e26e007a9562b3cf93aba07f63380f3794f06c788f9d176ef6572037e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
