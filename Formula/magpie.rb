class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7022/magpie-cli-darwin-arm64"
      sha256 "691986c919c68d16d83e8b60e7fe57d03398500835185fc82762e7db2cc79b79"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7022/magpie-cli-darwin-amd64"
      sha256 "d9d0586023be4b4d6d8bd19a21dc6ad644a14b0e3a9fdb2de35066cd844c3033"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7022/magpie-cli-linux-arm64"
      sha256 "270cd651395a707e85c603c1f9ef4b189a114c625f965c9321e547d5e20df011"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7022/magpie-cli-linux-amd64"
      sha256 "4e57584807ba01cdb7f4f4f0d2f7e761ee23ee189a32af3aa6a17e5ce0338493"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
