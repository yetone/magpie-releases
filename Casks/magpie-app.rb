cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5108"
  sha256 arm:   "507acad37a094cdfbcd2b8ab1ce9d44626b657e4b98c65e31492a50c86f397fa",
         intel: "f393991a142ff1bc14cca0948e21a53521cb5a5fa27cc16ebe7b989ab3db5793"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
