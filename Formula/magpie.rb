class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7538/magpie-cli-darwin-arm64"
      sha256 "e2bacb98bb5d0012d6ce7dc270a351819d4475049ec6bd5be09d1d74916d9041"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7538/magpie-cli-darwin-amd64"
      sha256 "d9e38a40cd4b675e928cb18ca4fd72da512aeffcd329750b39c63f8babb6dae1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7538/magpie-cli-linux-arm64"
      sha256 "0511bab87fe60f5dd8f6e9afd2202fdfdd48143ec1343f17dffa97b5d8cb6fad"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7538/magpie-cli-linux-amd64"
      sha256 "93733d398d50dc24210da69e1c6b8bc4f0964aa679672fc72dfeed69b885d4c0"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
