cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5794"
  sha256 arm:   "7716503f934705fe47978b31c7191241cecd3a5ea90aeff67414fda8b27f44fc",
         intel: "a5525bf934f6e3518fd075be1153504ce731d6dd9362e7cdb9de936a3d72e54b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
