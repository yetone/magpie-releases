class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5402/magpie-cli-darwin-arm64"
      sha256 "bd48fa434db452ed8963670f050d50403b8542593c66374304109bb527a6820b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5402/magpie-cli-darwin-amd64"
      sha256 "5d447d6904ec8532da4d67667a0a1a2ffd12f7deaf612d508d28e66accf6540e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5402/magpie-cli-linux-arm64"
      sha256 "215f7b7a3234c599c7dbc788f08c3cae8a2b9bf2a95069d17aec52e4cac354f2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5402/magpie-cli-linux-amd64"
      sha256 "253f782ebc764f7ebfdba83bcaa93393a492ea6f79bb0285b7d2fc84a2637744"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
