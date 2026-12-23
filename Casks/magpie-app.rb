cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7251"
  sha256 arm:   "60ac8d7601fad465f0c0f43acb583cb7ee6c8300ea68b83271d1b27654dac7d1",
         intel: "584638bf62f61c0686efe7f1d944a57a3cd6e8372e331752397e7ed6129a578b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
