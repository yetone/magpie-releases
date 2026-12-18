cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6665"
  sha256 arm:   "7e6e0ebe0d1ceacc21730cd7daec146f584458c563ce61596da87d42aea2fa8b",
         intel: "ee08e1906154b56a09bb7c78847072a5a3eb5ba94d350c247e6ce0302774f7b8"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
