cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7942"
  sha256 arm:   "b7fe0bd0fd89912975b3ee50e62be3df79ed812f1cff7a3d44c8446001cb2b94",
         intel: "219acde76e3a6b3908c75984b6e0d1ef3f022a94258c5446a1a1f4fa98355d8c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
