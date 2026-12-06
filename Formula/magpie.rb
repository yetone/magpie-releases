class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5807/magpie-cli-darwin-arm64"
      sha256 "a39fd26a103a57288b2c862d8c2d57f9fc1faba795388a6e2dfa6f81ed211dcd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5807/magpie-cli-darwin-amd64"
      sha256 "98e0b3f587c4c7a03d5ef22de9a87fb892d459eb83ec22389ea6e04fce81ab9d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5807/magpie-cli-linux-arm64"
      sha256 "f0fee30b5045ee7c9fd0f41c311bb74ead5bd1bc1d82e4cf12f6bc6c5f16b992"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5807/magpie-cli-linux-amd64"
      sha256 "00054922c9cd03394a902fa7dd9c97361144c8ec954bb947aed8eb16b0f84363"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
