cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6729"
  sha256 arm:   "661a0ba0688d014d0aebef0f49fb4d869c8a271477a49f8af0be7d5755c31bf3",
         intel: "377a6ddfbeef9b83d8e3f8bdf89573a0d629f78997e24d0f9524a1f7b1995d9d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
