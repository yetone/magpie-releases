cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8022"
  sha256 arm:   "b050ecddeebb74ba09e58dfbd6e467f274f7a993d6789501961a3a2067225f4a",
         intel: "b9ecb0dd6acd560dd81dbc1c3cd1d7693104a21def3948558e4b635f65c8bdb0"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
