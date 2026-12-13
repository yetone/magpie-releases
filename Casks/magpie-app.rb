cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6363"
  sha256 arm:   "540a771a354d96a3d109bc3d2a8a8005e8d98b1b315092e3309e864e47648334",
         intel: "43a37b1ec903ddd55b9deafe76570d2acfa9ff7ff68783ed27fbebcc364f4843"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
