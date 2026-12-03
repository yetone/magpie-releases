class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5449/magpie-cli-darwin-arm64"
      sha256 "ec6cf052ec839dfc94c485aec7cfa25df27d6645c0a6902bbd2f0912d01bfddb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5449/magpie-cli-darwin-amd64"
      sha256 "98ae391270acb757b96c33945e35792f84334a05b927a2446d78a0069cff6a7e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5449/magpie-cli-linux-arm64"
      sha256 "a5095b8b2e0f0cf0ca51dc04a0ea74425f8617464263729a2ffdfdd568a93844"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5449/magpie-cli-linux-amd64"
      sha256 "fb67e5825a7db7a2d5512b3364619c1d61c28c2b87e51ae4f72bab351ad4443f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
