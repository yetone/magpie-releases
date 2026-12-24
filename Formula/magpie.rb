class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7483/magpie-cli-darwin-arm64"
      sha256 "2686b407c40abd676bfc4839a22f171105f79d2d6e3851ed5a012f0b46cfd22c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7483/magpie-cli-darwin-amd64"
      sha256 "6c3c0c1ab7d50d50cdab6cc59070811ad68afa9d9148cf56391d6e28072d19c0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7483/magpie-cli-linux-arm64"
      sha256 "3182cb8d1e1d5a2799dda19cf3d475bee4c5be166bc991af51b9fe4ffd1b3754"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7483/magpie-cli-linux-amd64"
      sha256 "5c8974d61948b8b01fb7d53db653b16200d3f08d445689f9e653a5e4699d7458"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
