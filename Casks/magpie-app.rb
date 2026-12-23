cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7125"
  sha256 arm:   "105bff7e0c0207a1cb806921041c110b86d97bc5053d27a412f7c87f4079e444",
         intel: "95f970aa7255a3216458d8a0fd67318000f7d9f504e11f41888052fed2dea478"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
