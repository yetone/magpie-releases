cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6119"
  sha256 arm:   "8b31d474d579209dcae995f1b75618453411bb03c5c18799efa7091768c95bd9",
         intel: "5a544d901768f340a9db19a1151a965b00c5250c51dda89b6326791bbaf47a95"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
