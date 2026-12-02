class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5439/magpie-cli-darwin-arm64"
      sha256 "a9db75e3e54cd6fd795bcc81ec0bd06b75eca8553c5527c024304e5f0298b204"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5439/magpie-cli-darwin-amd64"
      sha256 "03a9e2e1b181d9a6de2655b9213ae632e6414d74cd2a87e3faacf46b05f9f914"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5439/magpie-cli-linux-arm64"
      sha256 "2b867e0117cbd852d5242d056d55e4529e050caa7e865e66a5812384d4d6d26f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5439/magpie-cli-linux-amd64"
      sha256 "8de93c67a255783a7c4c6fbd7c91b0047358e099aa76a3f6d27bd02dcc2a5d13"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
