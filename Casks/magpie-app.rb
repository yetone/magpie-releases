cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5996"
  sha256 arm:   "f55d1030f9f7748f66673fc1ddd4bf0a84512e7033e5509e056f1417de34df7c",
         intel: "c7ddd094e1bee21c8ba060688bb7be542e00cc34f38627fecdd255ee46cb781c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
