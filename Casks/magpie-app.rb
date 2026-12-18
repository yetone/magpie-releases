cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6689"
  sha256 arm:   "eb23ad7b688cd0d6ec87a4747e1b4a1cc0032cb18c34101e62ad5ed796f88226",
         intel: "0e8dfdd3e8f95faf29b62809f05d6f8b4cbd9534c7bc7b50b6bc4f8e6092d37e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
