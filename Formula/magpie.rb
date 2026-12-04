class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5609/magpie-cli-darwin-arm64"
      sha256 "e72e242f03fb5855b35f2bda9e509da7c5567e6677ccdc6bed66b0e75177c2f3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5609/magpie-cli-darwin-amd64"
      sha256 "8e4879d6f296c65a906457836251f59d8710933f671e69dc1acb4790ce37ef1f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5609/magpie-cli-linux-arm64"
      sha256 "9f42c8c6baa3119daf3feca0358c70fc2ec431ca4bccfe854263e35bf47fb16d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5609/magpie-cli-linux-amd64"
      sha256 "ef916c15ad8695f93833d65b49b885348e117315069447c0843373591d240c1a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
