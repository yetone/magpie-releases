class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5168/magpie-cli-darwin-arm64"
      sha256 "0caca68957d5a895f052c6ad070e93bb8915eb9bd3300eb0cb529ac009633aeb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5168/magpie-cli-darwin-amd64"
      sha256 "519c8ae39448d4928cd67ebdf7f9b7d4e159f36a1f42995191055764cb11c243"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5168/magpie-cli-linux-arm64"
      sha256 "73e91a366b800a06edf69fc127857ff86375179d89a4abacae1bf824a6a20b6e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5168/magpie-cli-linux-amd64"
      sha256 "b57e4ce6c3e06eecdfe029119bcb3a25aec9b649dc409feeae988828cb72f172"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
