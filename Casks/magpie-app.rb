cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6296"
  sha256 arm:   "e1dc480d09000f7d8dbfecaafe98ee0365d585879a3565967269120e5ebd5313",
         intel: "92674841e159d019277093a0f2780514e286ef9f9098de34ad8ff2200932551f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
