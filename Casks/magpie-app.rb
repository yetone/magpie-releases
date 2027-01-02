cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8260"
  sha256 arm:   "fbc44c16b5784faf0c5b54de54af1450b91113634304e1ff5f95c7cdfccc4e57",
         intel: "5fab7b54290118eadedd06cde44031e02e6bdbb85db5118d150e835d45541286"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
