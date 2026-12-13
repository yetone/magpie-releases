cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6392"
  sha256 arm:   "77e563a6ccdfec4b31ec819e01e7b775372df49fb92241a99961744a2fecf2d2",
         intel: "6b0b4a41350172104f6113da26811c759d6ad5808c93d676322850d1cea57462"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
