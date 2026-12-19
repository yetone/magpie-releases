cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6789"
  sha256 arm:   "f649103701d19a936d789f0e7d79e5510c3ed2f647b1669191979df4a8f115e7",
         intel: "957f4d4b01e83741ee4cc269fcaa2c5e1a3a8e54fbfebeb74a1d87a9038dfb7d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
