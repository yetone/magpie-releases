class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6837/magpie-cli-darwin-arm64"
      sha256 "0d55729393128232704fe5bb6d7853111fb7aa0bb22ef1cf92a7cf34f58c7866"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6837/magpie-cli-darwin-amd64"
      sha256 "76a7085288f194104f45419bf8cd2e28fc8c78ab5fb8f43c358e5c007a53c13d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6837/magpie-cli-linux-arm64"
      sha256 "869c0b6994674be1b93420d7aed430111ab48a34233bec26fc7949de4a0f17c2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6837/magpie-cli-linux-amd64"
      sha256 "da361827d2267540cd02091ffeaf274616e434178061c501cb5475649a3bbd08"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
