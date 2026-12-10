cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6131"
  sha256 arm:   "a78b9cb628d71b6324b2f1a73b3faf07042eead50f607d38861e58638d7466bc",
         intel: "d4a68c33eebc85561bfcbbaaf5a40bcdc5c772ff16974ff7410325ee5337d332"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
