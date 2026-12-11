cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6265"
  sha256 arm:   "49f26f2342df120226131b3d196791d8df6b1705658e5e19c483da3fa88e1818",
         intel: "20d0315cebbf0fd73e27f86b03b17751c7afbd53cb2fd71c9110e5713aa9859e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
