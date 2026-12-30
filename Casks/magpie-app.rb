cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8044"
  sha256 arm:   "d6d61fa22f64b9501851be0ebb8f898e9f5b3b09f94f45a33f6fbeb22b4d5839",
         intel: "b53b8342fa64cd1638e948aacae4176bd1327523e5a036a3368d8b1ff748a3e9"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
