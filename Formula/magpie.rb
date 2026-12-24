class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7328/magpie-cli-darwin-arm64"
      sha256 "7c31be5fd2afd91a376d1fcd0c992baeba5db4693bb8a041d367f08f70295d80"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7328/magpie-cli-darwin-amd64"
      sha256 "2a4a7ec5059270d561fad596ddbbf171be62b0c72084793e8a2603d3a4f0415b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7328/magpie-cli-linux-arm64"
      sha256 "6c9b617cf21b082e1d0c6134a22bd312c8b9cf49ea258dd4d3ca2767563c0c65"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7328/magpie-cli-linux-amd64"
      sha256 "4576904c8fa54afdd966cfff7ac2045054a3fd069cb95c8b9c7068cdcbdf2006"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
