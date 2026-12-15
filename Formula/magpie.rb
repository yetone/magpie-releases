class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6560/magpie-cli-darwin-arm64"
      sha256 "38f0ea0cb2643410780acf190ecf19e7f0ab45dc4bbd4e7099d25dfe1fd5f12b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6560/magpie-cli-darwin-amd64"
      sha256 "030c3c362949ca951dc6713298308e4b21d0d67b9f54bb372ce31e675b6d503b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6560/magpie-cli-linux-arm64"
      sha256 "61b57059f8d5935977c279bd09633eacb1e947b74f9cf9b527e69b5444af16df"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6560/magpie-cli-linux-amd64"
      sha256 "d27f1c7a3e5885d4da42f380074427310b43c4b940dd755a431ec1be8eda1ede"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
