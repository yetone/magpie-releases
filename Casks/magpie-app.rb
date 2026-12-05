cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5735"
  sha256 arm:   "eb2f20160ec43b086d3afcfc1f3456ee9acac6f5a4813c30bccb7c045e7b7843",
         intel: "946571f2aa3b8450a284aeaae61fec76bf21285816354237c76e56460f5195a0"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
