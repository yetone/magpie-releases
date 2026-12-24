class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7463/magpie-cli-darwin-arm64"
      sha256 "caf74d0375abb3c72ddd5fa8dbe286811aeab7d2044be509ba71b774e7714722"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7463/magpie-cli-darwin-amd64"
      sha256 "122275accbe89d50a51f21f403b328e71767da4f1583374148612a4e4c083450"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7463/magpie-cli-linux-arm64"
      sha256 "04d9c4a125ca6af01b047503666416824ad818caa8c974593c3f0963f83e67bb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7463/magpie-cli-linux-amd64"
      sha256 "f49cdc9ed4ffdaa10f314b28c9033d3f367c1dcba9fd3bd3b5ff1cf94d861a59"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
