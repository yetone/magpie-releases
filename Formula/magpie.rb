class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7981/magpie-cli-darwin-arm64"
      sha256 "ff3055987d9bb21dff5809ce2c981af3a4b2e4169b8143f7588c34eb398b46d1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7981/magpie-cli-darwin-amd64"
      sha256 "387e7963934c526fbf318a3ef5200b9975ef35a9c54a20a86c3bc4ea0a2794d5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7981/magpie-cli-linux-arm64"
      sha256 "0dedd1783cee0f4896e050b42ec3824518ea8d4895460ba421553dc8bf8a7fac"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7981/magpie-cli-linux-amd64"
      sha256 "7c509704556139a87fc9e1770b5b95a49275f807c12956d93bccb32b20c277be"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
