class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7277/magpie-cli-darwin-arm64"
      sha256 "8d125f59fbacc70534c96254abdab7c9db46cd78cb885bc4bb0f879cab94c391"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7277/magpie-cli-darwin-amd64"
      sha256 "cd4509aade722a49a2f94448f23c94bffeb8537587d121ba0b5135e2e576852f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7277/magpie-cli-linux-arm64"
      sha256 "cca98af5797a7b4d4fb6567c5f91073a46f63cf7b2590447a5bfd1eb7c2e883b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7277/magpie-cli-linux-amd64"
      sha256 "dbdca4b34e94aa5e829c47125ebfc10e1c2dbc0b396c21b9c439d7d50b099751"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
