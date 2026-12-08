cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5956"
  sha256 arm:   "fee4580a83919b34462794911f122f21ee9bd4967c6bda7d103f56d3cab721df",
         intel: "98cfe273f5298387dcaf72599938be014640bb6c178f97e553e833d08e597d4d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
