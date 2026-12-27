cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7891"
  sha256 arm:   "cb19cc68ab594ec0b9e973ab4012f4597c403b8664527df787b4435c0f502871",
         intel: "b492ce399011d82206838c800a13cdf5b096a62fe436a986c500d979787939c1"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
