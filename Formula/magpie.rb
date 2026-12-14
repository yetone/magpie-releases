class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6441/magpie-cli-darwin-arm64"
      sha256 "13982f49777d9fcd82178d90ca121d2ce79c4771eb44457b30361aa568c66b08"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6441/magpie-cli-darwin-amd64"
      sha256 "f06842cade4b156aeda605c1c5bf92d60d72c29a80f264bf95c37ce57a41712d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6441/magpie-cli-linux-arm64"
      sha256 "b5ca58e68354f3483959f558db09d9c51696ff72cf3f33e82953cef5b4e0d0a2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6441/magpie-cli-linux-amd64"
      sha256 "1377cbac0c3ffee5d7494416a4345228d89a405db72f111d7847e0be69a09d75"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
