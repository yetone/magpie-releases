cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7285"
  sha256 arm:   "2bdc6cac0cc1c36c24746979861c12907418880e245c3ac9686b542d05b8b144",
         intel: "d94ff06160273a2c88f4c372b7b475d77446f4dbbc3aa2c98cb522260efa164f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
