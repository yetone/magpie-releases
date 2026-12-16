cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6634"
  sha256 arm:   "7cb655d1859270e2e54ce1cf1fd8c258fe30048200fe1933a5eb0b60e2ebe2c9",
         intel: "abfeb56b0510d9ed7cdf0714892ce1188f7b6700b8384e9c21310ad6a82d6ecb"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
