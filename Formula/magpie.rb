class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5308/magpie-cli-darwin-arm64"
      sha256 "d6f8ef9705a2c52177d4040e6439506d1602d99fc6593a552afc091400c75365"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5308/magpie-cli-darwin-amd64"
      sha256 "d60147b0179e9f6f504a66e74ce0bda0f9e4085ad3457bb0b43d7a99e98d115b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5308/magpie-cli-linux-arm64"
      sha256 "339adf810d587089ee0cbb889a989473dbca6ec37b1723acf73f8729198df89f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5308/magpie-cli-linux-amd64"
      sha256 "08816a492867e44202912269d2f2837f01a17a0cb42ef8a12604296a02b6db14"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
