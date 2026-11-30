cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5182"
  sha256 arm:   "bc4f08199e2bcd1f4cd9edad3fe60ab5c7fc8e2be27890625a34c4e7ab451529",
         intel: "df00711f7666f57ddd57a2ec9167e887a82972f1197f7f148246a7a89c4c1fd9"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
