cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5238"
  sha256 arm:   "d999c49cfcf31e73f064d0e2a1045b5747839179c616a8efdee0b9ab0447c9f3",
         intel: "534bf73b79fc828f937da7938497951518d1b6135c99cda80dc4b03c5c6bd248"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
