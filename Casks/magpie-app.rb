cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7933"
  sha256 arm:   "d9428055ba95e903cc2f4d49ae7487d30d705f8a2e00e352313c1157506c9944",
         intel: "6e0ebe23d0f2ce9017e407112967aa3074753c5a78c8133cad06049f93936193"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
