class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7600/magpie-cli-darwin-arm64"
      sha256 "d0ddfc3a14d3deac60e37e2577b8cc0b84afab091dcccf0dc35abe71ad3d3754"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7600/magpie-cli-darwin-amd64"
      sha256 "d1fcdce7dfac0eae663533fef6906be0a5d2f7da0491421b870bcc305bc75fe0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7600/magpie-cli-linux-arm64"
      sha256 "d26a30c9d6ef8695608e3ee5aa2ccdb839bb6f08f8e663e8191cf6f59adda0d4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7600/magpie-cli-linux-amd64"
      sha256 "1d020c026fa530e5a5e01828bb11c91a881bf5bb16e2b1636e52431b3a172401"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
