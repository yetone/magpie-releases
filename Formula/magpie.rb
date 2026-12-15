class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6500/magpie-cli-darwin-arm64"
      sha256 "ef1eb9512ce0665a99eb29f65533af39f102335b002e9df04d57a598633b0341"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6500/magpie-cli-darwin-amd64"
      sha256 "158665a28efbead8cc184c454ba459dfe3422c828af90920eb855832604b2688"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6500/magpie-cli-linux-arm64"
      sha256 "4e36d47117dc94f82649491d6208cb778359fd2fb39f093d87db86626868fc7c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6500/magpie-cli-linux-amd64"
      sha256 "9e371817d7b60c42c511cadd564de340d43ca1e7e9bbd49026b722df8497244d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
