cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5229"
  sha256 arm:   "53cb45695cb6a364471b95ca99feab220c1c7a0dd7d08d28f23b934212652e42",
         intel: "446d98b63f201c8fe7aa7aca831d084d0566ef51e883e9a8445d74cf0ae601ce"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
