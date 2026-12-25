cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7704"
  sha256 arm:   "686c4650965ed25e8034b746cee5a12c3b16c2feb0234897c2b3f992eccf4a3d",
         intel: "22efa86ef35a923c36995e1dc8436cac40ad88ebe443760b28fc2664bc4dc775"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
