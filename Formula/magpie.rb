class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7993/magpie-cli-darwin-arm64"
      sha256 "9a460414352c02661c8aca3c9fcbb499daf0b409ae5779d62b9a9795150bde41"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7993/magpie-cli-darwin-amd64"
      sha256 "deda94f49670b93a623c24ad15a268812853831020ec1be04de4d6a24b0a6715"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7993/magpie-cli-linux-arm64"
      sha256 "ac332a460f0aacc0feadeedfc54f6f53bd429bc7779e925e98ef401eae755ac0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7993/magpie-cli-linux-amd64"
      sha256 "008c93c068453ad8f4f815b8f4a1918dea02b0e124c52565c0745a68ff1f059f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
