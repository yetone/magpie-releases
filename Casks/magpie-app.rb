cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7885"
  sha256 arm:   "62071684c571393de80ad989fef1e174ceac3fcd8aec5d6f56b30e65f3bd98a1",
         intel: "2e41ea19156c8ef286512c518da5afcd0e90f3adc37a57952ea9e444945f64be"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
