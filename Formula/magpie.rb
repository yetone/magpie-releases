class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5273/magpie-cli-darwin-arm64"
      sha256 "c4692715e65c0fe3584210a14665ebda5d5a43b197f392928e17260af7179a57"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5273/magpie-cli-darwin-amd64"
      sha256 "17d2874f45d9c88a64383f79f07896f575f2db357f4b35aa81737801b91530ab"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5273/magpie-cli-linux-arm64"
      sha256 "a474562e25e5141c78c938894bf9434f6202d3f99827f2cfa3b78a8310486e29"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5273/magpie-cli-linux-amd64"
      sha256 "3b79fc2cc5a52012d9f20049e5fc5bcb81e8323c0f1232e8148240c34553cc95"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
