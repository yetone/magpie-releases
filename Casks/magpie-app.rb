cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5299"
  sha256 arm:   "5dd64d98a6b62b52ed8b76af7741a27a22dd42baf66a4f6cfd0b1e94346ec97f",
         intel: "7bcd491b6d99e9552f09f26ab7eb2eab0ed6cfa7a74fb4314510583b8e7d3826"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
