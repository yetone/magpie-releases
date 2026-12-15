class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6507/magpie-cli-darwin-arm64"
      sha256 "5ce0bca1230661d9c772911afc0f26422729ca681911319b455c4047395c8492"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6507/magpie-cli-darwin-amd64"
      sha256 "2417e1258e52b3cbdc4553b4157811ce4eb7d2384949577a3cdbb783aa60a62f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6507/magpie-cli-linux-arm64"
      sha256 "cd4aa53fceaba4caed4d85040672ca7b9b127fa61a6dbb40ca19ff4c719ecaac"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6507/magpie-cli-linux-amd64"
      sha256 "0bbaa3a4f26d0e8cae1606a23ab0c99ae6b1a111db29bb8078531d2fe6367cd9"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
