class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5398/magpie-cli-darwin-arm64"
      sha256 "bf10775ed24751ccac465fc7231086be56a7800cdba263b7b888f6479c7db813"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5398/magpie-cli-darwin-amd64"
      sha256 "a78ddbf6641edfb6f6275b520b0c0169d639f1f6064c34e5fa1ec6fe7b7349b9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5398/magpie-cli-linux-arm64"
      sha256 "457702ada92efadbafdfb9bc4c8e4e8c4e30521297a5f6893b9093090dfa6552"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5398/magpie-cli-linux-amd64"
      sha256 "c74ff5ade16a9795e77efd6a421d12f377177bfd5901ae5678535cb48ed858e1"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
