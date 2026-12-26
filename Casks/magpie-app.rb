cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7735"
  sha256 arm:   "23e3c823a4239c94e1af8aaa69e7faeb357b574e935c41bfac16a4820ef27527",
         intel: "748533fddf2340eb63ec8c73bb0ee4eadce9b4af81f4d11c88a56d3bf260e21f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
