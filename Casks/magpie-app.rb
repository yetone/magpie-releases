cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5261"
  sha256 arm:   "0cc5cbb60e191a9aa3ed6a6bb17afc67462ab05305f2cc19649f633eb6284b32",
         intel: "1f784ef074e49f42e03914393e4becbfc12e516ddac7128d7c9363d2dfec6cb4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
