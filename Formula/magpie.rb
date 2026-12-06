class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5799/magpie-cli-darwin-arm64"
      sha256 "bd7a053d400558fcb9159537dd1b5ce4235b36e1cadf8000811f32317105dfe2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5799/magpie-cli-darwin-amd64"
      sha256 "e0f3270602fcb06a58f9b81884a46993ef5e6565adf3d6c15b08bc6ad79464c6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5799/magpie-cli-linux-arm64"
      sha256 "4f28023467453d73100d71151b2a9f7fa1aac1e46b579ad48381a59679c5213b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5799/magpie-cli-linux-amd64"
      sha256 "8aaae80882e69c92a052900534d39ac81d900ffa9d4fb60866f9d16bf0cacc50"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
