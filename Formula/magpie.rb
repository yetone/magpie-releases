class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5738/magpie-cli-darwin-arm64"
      sha256 "f1799f2008df4727c140a26c6c3fcaab592b57780ef28fffdc1324814f193e1e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5738/magpie-cli-darwin-amd64"
      sha256 "54d80952bed6a184d41d0ec015b9e2b3fef55f9f491348370a8b926effbd54ac"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5738/magpie-cli-linux-arm64"
      sha256 "45c4117a926bf878de925609f1e1ae8dba9d081a5b8348b3a3a3529a4e501b0f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5738/magpie-cli-linux-amd64"
      sha256 "9db9cbb0e9fd9a957503384f56fbefcceb151a4bdb4befbf2beff02865d51a5a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
