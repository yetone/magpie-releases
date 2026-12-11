class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6258/magpie-cli-darwin-arm64"
      sha256 "33512b2a98bd741b8c31750aeca64cf0660ef15c9d3f9cb9a510dfc137d69795"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6258/magpie-cli-darwin-amd64"
      sha256 "76679189914b89b73a5dead2f63843212b551cce07ff512e2d9e4021c482020d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6258/magpie-cli-linux-arm64"
      sha256 "f48b2af99dd716a8e664289832e7a653bbe347d151b665c7982d5243398a643b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6258/magpie-cli-linux-amd64"
      sha256 "73218a6319da13617d47090c5dd10b367d4f3b4884d68ecf4cd678c7cdd221fc"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
