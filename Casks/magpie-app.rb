cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8156"
  sha256 arm:   "5c888a5b59899a8ae7cca91534397da822894e8c2aa3aff553b3834bf621734f",
         intel: "eca5451a0bf05ee1634fc160c9da1e2d7fab3247972f065bb6e4247e7320f460"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
