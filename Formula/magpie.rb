class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5118/magpie-cli-darwin-arm64"
      sha256 "41fece760058cae98a4a100af4e4c40b2dc69377aa4ae8e1381b022812f50417"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5118/magpie-cli-darwin-amd64"
      sha256 "4044d715dfe83e6a2994fd13a0ade0c5ed7c88335009861e32540fab1ae2a392"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5118/magpie-cli-linux-arm64"
      sha256 "af39f8545cde3d94842acbce4e3e9b6be7c4e3fa9b595d510c7956d3a9b043b2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5118/magpie-cli-linux-amd64"
      sha256 "2c30fb43de4d03c091db3a3358ca6c6b6923222772588d5668cc2c46a42a5199"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
