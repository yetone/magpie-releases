class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6706/magpie-cli-darwin-arm64"
      sha256 "92d00bc428a5845dd43ec2027aa37eec7dcb2f75ad46105a37400b33d392816e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6706/magpie-cli-darwin-amd64"
      sha256 "ae3b36d9102ab62fbaa245927bf9438cd5787c40971dad1f824a40278dba4aaf"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6706/magpie-cli-linux-arm64"
      sha256 "af5c99af7705e9b9c20168c272107e77cb6de8ddd2ba216acf76d61bcd59dfbd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6706/magpie-cli-linux-amd64"
      sha256 "1b612d596e9c91019273c15f33dedbf3f6867376b1047064a1dcc63571df224b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
