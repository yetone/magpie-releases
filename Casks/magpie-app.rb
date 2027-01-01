cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8219"
  sha256 arm:   "8615def325b89d72aad3cbcb2b8289e5f70af8082a46ceef917cf8443963af65",
         intel: "bca8f71c3419ae5149da5d8dfb141cb41c9e4a160dbeae5b3e194d94d560d95b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
