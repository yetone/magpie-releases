class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5333/magpie-cli-darwin-arm64"
      sha256 "91ae538e70ac67b5921860a615471b4e399de2cc1fefa34dd3e6f25a25dcbaa4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5333/magpie-cli-darwin-amd64"
      sha256 "6f566b345747f50fc2f1dd80694835eac2b13eb0dbe1f4de43f66e7c5b35f655"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5333/magpie-cli-linux-arm64"
      sha256 "1b203bcc11ce1ea57f2a24bdfc43a9bce2e39aaae137ccee7ac95f2210e9bada"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5333/magpie-cli-linux-amd64"
      sha256 "0feea56ef1aa2834dcd3e4d940550d002c4fd3f8df2e796496f0bd173ec1f883"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
