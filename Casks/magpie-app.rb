cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5571"
  sha256 arm:   "2be51155a6e51ba736ea46319eed888ff4ef90dd4d680b6c95c648cd9dacc944",
         intel: "1f2b643e8ff98aae051ce8d9072720fd56281a0df06905e498cb59f0db0b7b29"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
