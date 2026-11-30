cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5136"
  sha256 arm:   "16d4bd919b34e0443384720e1d78a5846271cdd2555012d86a5b76d241766ea2",
         intel: "ef67514ae42fda16ef8cda20e31a7e6ca11092a58997d12e1411c536dbecf31f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
