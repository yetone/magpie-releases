cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5363"
  sha256 arm:   "3f9af155462fcabd58690d4564ceb153aca61e0f3e94244784a8fb936a526292",
         intel: "f8af632d21df55461d00fe227b218081d6a28f17f09590a3741a4c4d580ca860"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
