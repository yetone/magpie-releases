class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7719/magpie-cli-darwin-arm64"
      sha256 "46244d1dd8ce0c92a69af1ae9025a716c273e075b0e8d33a3be7e9763e96119a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7719/magpie-cli-darwin-amd64"
      sha256 "237017e43e06be85e899dc411af0cc916b110bf79d5e42759fed2eabccb6b9ac"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7719/magpie-cli-linux-arm64"
      sha256 "273f20d05d937b09d10f814303914419f7ec44a9f479092d45ece03ef90b4a2d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7719/magpie-cli-linux-amd64"
      sha256 "d3b949ad3fec11f0e318653f6967b8b9fd8c025f3a4e83825ec7941a7265ac7c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
