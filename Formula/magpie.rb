class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5766/magpie-cli-darwin-arm64"
      sha256 "13ad4039cefe1d99edf6a04650d8663ee222ddf175fafeea8b29889e93d9bbd1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5766/magpie-cli-darwin-amd64"
      sha256 "6032e5564e6aa2dd11c7aeb7ef237717e5fb324b51d9249a4531f96ace40c527"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5766/magpie-cli-linux-arm64"
      sha256 "a1f3a0b91b6cb202befff4caa80b5d18d6eed93ed3a20085a35982e8f5d35175"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5766/magpie-cli-linux-amd64"
      sha256 "8457c202142d3768b6caec27c5605bd1727d2b8a64592e2235329e268b64a040"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
