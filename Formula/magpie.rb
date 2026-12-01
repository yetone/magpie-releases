class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5282/magpie-cli-darwin-arm64"
      sha256 "3f6807c4fd1cd4d3ef7eebc1d8c113aaaddaa64cdba2e36ce3a04e54c32d563c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5282/magpie-cli-darwin-amd64"
      sha256 "2103e15b108942f8e204cb1e8c50d41d34bcfaa55358a1b2a82ae046054afc2b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5282/magpie-cli-linux-arm64"
      sha256 "da7030f3435680e11b0bc85b75792936fd0d22a325e7d8f277a56544ff96fc35"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5282/magpie-cli-linux-amd64"
      sha256 "ebaada5c7be18f01b45c1e023d9f418907ca0ab711b6ea63d10a17bf2a48cbf6"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
