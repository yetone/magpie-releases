cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5249"
  sha256 arm:   "5978e20c90189edd11b51a0bc644fd2d30ce3ab3540a0587eb4fc1e589d4f5dc",
         intel: "f92bd497a33cbb70bc6e10d8bba8e5fb7dc116bf1c6a7d415a5b1f04f49a0daf"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
