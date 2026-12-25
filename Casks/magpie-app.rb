cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7547"
  sha256 arm:   "21c1587e36c546113daacd461b23b97b620fe3c674660b13148fa43653607515",
         intel: "f58f5353003ad36980bea51527b94b71ca46884874f0ede0d49a9d367f080547"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
