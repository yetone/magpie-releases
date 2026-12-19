cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6811"
  sha256 arm:   "fbd0c291394ed4c716fa0b5f2d934cfcb5755a375ce271e369db085058e46bd6",
         intel: "b68764cbe848abbb4a7f6d4923ab4c45fec2b1029372d611bb72bdbd0088486e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
