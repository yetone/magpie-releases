class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6993/magpie-cli-darwin-arm64"
      sha256 "776378f9708b5f890b8d9e98e5d15d5d8105b9263283fa4a4f55e0aa0c955392"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6993/magpie-cli-darwin-amd64"
      sha256 "9adebbd00a81282945041b31dbf8a408d63b24b3a0eb1299c6e8c038a2467080"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6993/magpie-cli-linux-arm64"
      sha256 "90d4411417c300ada7d00095d68685bc54a69668639668f389f1eeebf72a9bff"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6993/magpie-cli-linux-amd64"
      sha256 "8ad51f2b6471aca3454f2c96676b2ca2d7a14da4dd2da4b82292131c75dba1e6"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
