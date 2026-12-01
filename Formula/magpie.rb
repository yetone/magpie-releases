class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5322/magpie-cli-darwin-arm64"
      sha256 "e4ce82d0098f95666412af04b2634724e62b00ed884b28bce4d9f8b716354836"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5322/magpie-cli-darwin-amd64"
      sha256 "5fe7c756fc2d16be01fe33dd9d58fe994339a856f7691bee6559e9ae09dce10b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5322/magpie-cli-linux-arm64"
      sha256 "86a65e77a9e1f64c56a54947da48cf45205b45a139ece8d723361ae0dfa684fc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5322/magpie-cli-linux-amd64"
      sha256 "2397526b0e4bfb374aa6842b846fb0838445a0e1ad1a3746a1e863684b962e41"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
