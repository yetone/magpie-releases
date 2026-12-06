cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5790"
  sha256 arm:   "50a584093d2cacd46bb3e9a75b994bd5aba63f5a73ce9d73e84f6d798251dabd",
         intel: "adcb60a46b1a5298c96b107c1ca3ef07c39cb44b6f1155622b46407a7f911622"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
