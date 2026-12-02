class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5330/magpie-cli-darwin-arm64"
      sha256 "592c22604d762bc7b20126fbfacc642a87b5adc7d5cc97786643cea298e2c75d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5330/magpie-cli-darwin-amd64"
      sha256 "a6f612bd23ba8c54a26cd6a97492bcb31731f57d676f8700546568075427e264"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5330/magpie-cli-linux-arm64"
      sha256 "fd9c7d40134ddddbc3462d8985fecc498eef03d9bcccc86548b0e5085f697317"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5330/magpie-cli-linux-amd64"
      sha256 "5c99db898a55d5ba1669e96376151c1ca7fb6fa1e479c2d58ff430df017338db"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
