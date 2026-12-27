cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7867"
  sha256 arm:   "27dcb478c9d32a0531e11194cfed1eec05fb23730b4694496c07f30293fac570",
         intel: "f0be723c538dbf92d679cce238af386456f9a42953844af27704bfd670728089"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
