cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7587"
  sha256 arm:   "1ebacee6499b31f423857c8a8689f81106b304e549e8e438191a177c798f7119",
         intel: "8dea6389cd19169ae2a00f2150eccca9bbafda49226c26d2c6041f2072385c5e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
