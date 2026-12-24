cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7496"
  sha256 arm:   "b4f22f538635ab92d6d36a75b1281d275288971f1753e248c44675c099affd25",
         intel: "78cb06b3efa462e1d576f190a46bd411ae3b2c56427ad59ace2a0fdaa4e785fe"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
