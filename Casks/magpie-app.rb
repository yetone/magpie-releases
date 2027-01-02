cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8251"
  sha256 arm:   "d418b4dd4949988a70525f08b5f81e48bd94276a79ce61c1d6636da010cbd6d8",
         intel: "1f9cb91b3a25e84dbdd683fe3bd7130294151c3aad10a8efc947d2e608c6df4e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
