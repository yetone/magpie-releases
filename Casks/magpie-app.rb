cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6770"
  sha256 arm:   "cc0452dad042d89891ffa759a2de6c19d21d5e1838ae5c7ad192fb55635b0fe5",
         intel: "ce693c22ba8952a1d14796ab3d8301f3214e70bf13f9849e39a5ac4c6659ae49"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
