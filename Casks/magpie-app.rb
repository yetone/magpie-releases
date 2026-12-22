cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7111"
  sha256 arm:   "c8dedd8cedacbd5bb50572da3cb0a1bcdc5eb8cdd96399773e069b6d8c6191a0",
         intel: "02c98322b09e2947bbaf487d937d25625631c5ce8aa34740af36716e15077db9"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
