cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7949"
  sha256 arm:   "bd167d9fb4265fcd47f7af718b873e7bb3a0e011110c290efc21280d92e8ee1b",
         intel: "0b1fa07a2118fec911840786d18f36b09863482cf147a822b3070e0a073bf49d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
