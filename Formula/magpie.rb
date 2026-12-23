class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7207/magpie-cli-darwin-arm64"
      sha256 "b838b4a60af53e574df04272759cc1928679ddc75c0d3b08fd5b4e08d918ffa1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7207/magpie-cli-darwin-amd64"
      sha256 "bf1823b17e40ff8568077350ad9931b596aceb88b1ac27231b81ee12582304ad"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7207/magpie-cli-linux-arm64"
      sha256 "4234e2434d856591c605e34b4d88bb9bb8414acec9fd0fcc169dfeb159f584b1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7207/magpie-cli-linux-amd64"
      sha256 "ca2720c73cf1c3ec22bccb65dc50f6c4dd81640be1339079ae65ad088f5244c3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
