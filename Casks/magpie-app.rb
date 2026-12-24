cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7369"
  sha256 arm:   "e41f18435c5f65c89baf4f3925559f192ee7e3aec1eb8b3f1fcf6a02a9da2112",
         intel: "93d05670c6e2707389df10362807f3974915e7dd7391ce2b7a14fceb18fdc7d7"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
