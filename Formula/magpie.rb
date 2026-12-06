class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5786/magpie-cli-darwin-arm64"
      sha256 "b5b519eb2d48e13e5a882a1746f45e98d754cac0ae441baa96c719ef1edf7de9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5786/magpie-cli-darwin-amd64"
      sha256 "4ddb6840f0190a90552c82ecd6fa99dcb5c40307403e563cb893c9e5eae662eb"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5786/magpie-cli-linux-arm64"
      sha256 "337cf85d27c475c6fa7c721c7f0438f078a96859b934b59e43f0adb26a5f0326"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5786/magpie-cli-linux-amd64"
      sha256 "bf107378f7d77271614aa90c1360df5ab32a15dd7562e2e314bab09b595337b3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
