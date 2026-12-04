cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5621"
  sha256 arm:   "912c5e36de8f245a0108fb57436e51ca4a96d0583372f9328579ccc0cafdf194",
         intel: "ff96b20d780d54491ddca62b0169b6cac4063225b8a2b3a5a64e602cf0336b90"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
