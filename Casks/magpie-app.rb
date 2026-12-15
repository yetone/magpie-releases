cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6509"
  sha256 arm:   "c8389512daca85b41ac38e910d04e50a52e5f19b999cc6ed953b31144c93f23b",
         intel: "546a49cdaed90def89f8eac650e7469536fa44fe4153f94a0691a5013b956042"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
