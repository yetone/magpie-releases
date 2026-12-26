class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7747/magpie-cli-darwin-arm64"
      sha256 "6f75677d408e262a215173c269deee43b377edba3fbfc66593b81d232f96a499"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7747/magpie-cli-darwin-amd64"
      sha256 "bbdcb55c21b5a24e8b7d22e9548c59d5719ded8d651ecd7ab8965acee76c2280"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7747/magpie-cli-linux-arm64"
      sha256 "a2cc11a4f2d39c36e9ce80b33f323917c7bf0979eaba79acb8cd2055dd623212"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7747/magpie-cli-linux-amd64"
      sha256 "23d7971f2e30ca3bc208681d4fb7264dceabd16ff09946750d1439f967a1dd26"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
