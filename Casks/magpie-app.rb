cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7238"
  sha256 arm:   "7995eb473677b8496b2c3ec06704c69bbcaf9980572fd2313c436b3e94cbb93a",
         intel: "38ed9fca490420f43432186816d610dc76a292ef0467ce9b5a622ff7c82374cd"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
