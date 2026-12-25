cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7581"
  sha256 arm:   "47d82619256a6ad6617c280b8347da8e1ad93da7bd42def53a7365837fcafdbe",
         intel: "4ff36a50b50b5caba835f6b1d3eca03c379e919e657eed03574b59b08c6da833"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
