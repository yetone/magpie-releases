cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7746"
  sha256 arm:   "cdbce1f8597b5af0b1eff6809215b017a691e3fcb3f4c02b9305db8f9b3d7d6f",
         intel: "8d5bd28f2a2772348c4663c83c6f6e2c0291f7fa9ae508622f1c70aafbeabe6d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
