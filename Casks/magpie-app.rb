cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7072"
  sha256 arm:   "8aad9e9d5fcf8936e09c5fc2ed61042829c5f515a05ad50e3fb39d74caf64009",
         intel: "4be08980e9cb8cef57fc239304c08c70235c8ba75385b8239924ce14a7668bd1"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
