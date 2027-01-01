cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8232"
  sha256 arm:   "37b823785608d822bc0a049c5b0757db8451b3b9a72759024819f577f3c66cbf",
         intel: "00a0e9e62f307bad1da205e3609f288760dac78c1da88366c3a03fe11b698cd1"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
