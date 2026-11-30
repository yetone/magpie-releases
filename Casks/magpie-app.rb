cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5139"
  sha256 arm:   "03a0eb89a4de44486b4b9ae5c084129483f7c3dfb0a629c69eefdf07a0820c4a",
         intel: "bf2d04980a072c1b464a0729018cbb1261b48f01c91dafccdc9ce2ef15578473"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
