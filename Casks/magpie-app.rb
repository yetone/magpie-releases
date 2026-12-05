cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5693"
  sha256 arm:   "265d5a2e627c5b5468ecace17cd7820e7ac04697717b4d93b333332497ed5ae2",
         intel: "8d810fb5ab87e850c620620b9fccf9a38291109c979fa86123852023fb479708"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
