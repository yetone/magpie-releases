cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5219"
  sha256 arm:   "8cd84df5963232aceee5c94a2d297465f516ad5cf5d540a8c677090a0a72e5f1",
         intel: "0d281f95e8c05ddb325bab4663a0102fdc4fc99921de9750be1245fc09586df8"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
