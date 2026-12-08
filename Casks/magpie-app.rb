cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5917"
  sha256 arm:   "ed08743f693e8a45dcc3cc864ccdb829924b7307b5400533c497845810da9ff1",
         intel: "166cf89a3876ec91173bcf9378144a4c2ec95a48a5a00ca134a5892038ba4ca4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
