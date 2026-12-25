class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7546/magpie-cli-darwin-arm64"
      sha256 "3c7abc9c2dfedda978998991494d69c6b3351f3c4843f64606ce3efe373a5914"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7546/magpie-cli-darwin-amd64"
      sha256 "6cff3005705143a86ee192c5e07112c372f458d097dbd702a8e2ffa458dad591"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7546/magpie-cli-linux-arm64"
      sha256 "44ff61b5de6b018d4f295476b53cd3797d0264385d4a2db2bf3dfdb40935f23e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7546/magpie-cli-linux-amd64"
      sha256 "1abefc12731264fd7e032e1a421b7ec0efe9b8b86e3e42fb4d5c2e4037300880"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
