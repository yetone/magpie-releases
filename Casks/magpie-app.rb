cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8216"
  sha256 arm:   "e4d0c10110eac41cd83c13b50beecbc1690a4ec8438fe0ff533fa2134c06dea2",
         intel: "12437b0f954976bd878f8eecc9f6a723620a9b96dc057df4a7cddb2be4bd4dba"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
