cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6050"
  sha256 arm:   "3e3ebfa7e149a34e635c39546bf5504ecce462bba744cbf1ab9b38fec22dd416",
         intel: "6c3f03b2dd426a9a3d92c0845aa3a4013096c0fb5817c2e939cacdfbf2309fc0"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
