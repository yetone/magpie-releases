cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5851"
  sha256 arm:   "caec85a18401f7812ef0b58ed459e261a14a2a7816398dc99ff2565eebf909aa",
         intel: "f2662aa2006047b39aa7892f9cbc41046e8857ebe2b1733714a455b8bc044b5b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
