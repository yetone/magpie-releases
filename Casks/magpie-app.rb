cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8049"
  sha256 arm:   "331474bf3e5baba0651d422b6b2edde63be58c9bd8fc2241f6eaea9c22abe5c8",
         intel: "259bae231ba4d813c6324b84b3894581665276693e14eb8cd92b7fe7c19057e7"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
