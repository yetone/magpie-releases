cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5146"
  sha256 arm:   "1f8f914b41ccd7cef31b41cda5b108c46ddd3f62db1c5c23ad6388ae2c8b8db8",
         intel: "37fdc915512c27cc78adc80e245d9a87d08c474c21f61fe4edc6fddd6fb31a81"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
