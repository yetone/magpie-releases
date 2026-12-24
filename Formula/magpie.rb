class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7458/magpie-cli-darwin-arm64"
      sha256 "779de162d855b45d1847765c5cb87cbfa08822434f61cdb20e930acb85896a8d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7458/magpie-cli-darwin-amd64"
      sha256 "0d6ee259da2b422efe292177a4030b41080734220b0e72b557c36f710c1e938e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7458/magpie-cli-linux-arm64"
      sha256 "39c17597496c895b7302ac0950bfe822911f5df22d36f996f3650a49898ce13a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7458/magpie-cli-linux-amd64"
      sha256 "dff09b9cc0358cb9f921b46401ad56b1fffcf02baa711e682925417f303c3c97"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
