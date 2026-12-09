cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6058"
  sha256 arm:   "cc4f8a586ebd1ec663dd484b34b8ea6d9a58ba28e50d643994b5db64bea9b0a0",
         intel: "3a9b8198de16f3c24b5f4a7ed7bb952278534d2dbad16eab35c042f8b7ed8e33"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
