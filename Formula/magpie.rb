class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8090/magpie-cli-darwin-arm64"
      sha256 "19e5b26780c84c37268635a2bcb09090a143d4cfc015b8b0292b64ceb1bce435"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8090/magpie-cli-darwin-amd64"
      sha256 "13aee6a538d689588ba951531e67214cc90c2346f6a898015a4402e9e73ad5e5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8090/magpie-cli-linux-arm64"
      sha256 "c43bde98314e3f4a8e389dfdafc6a500a05bfc96dfbb020dee9906c3f1b2186f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8090/magpie-cli-linux-amd64"
      sha256 "f8ae4f5602c785c031193ab7db83d273baa0d3e9b34c4b6ebe315f78e83912d0"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
