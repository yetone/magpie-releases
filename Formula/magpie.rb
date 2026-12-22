class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7064/magpie-cli-darwin-arm64"
      sha256 "6524dd0765cf89a14b6b22680d0e4e3a8008a8de727132bb7d3274e87d25dc19"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7064/magpie-cli-darwin-amd64"
      sha256 "12491fe8a709b0eb93312cc4b16164468c0295e54d2b2b0cf401b98012f36bce"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7064/magpie-cli-linux-arm64"
      sha256 "646cd573579acbe738cda8dfaf273208a245adbdbc81e908811e19bd27abc9a1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7064/magpie-cli-linux-amd64"
      sha256 "00ea3b6d030aa26c33845379afb9189fc69446b8e8999e07b4ba8f60e6d66ad8"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
