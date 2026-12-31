class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8108/magpie-cli-darwin-arm64"
      sha256 "1d51412e14fc44f0238ed119c4ed3499f988416f8955307b6e55ad6457989bee"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8108/magpie-cli-darwin-amd64"
      sha256 "bac91f1c1d59e2e62e679a67bd171c58fa2d506a0214b3fec6540cc416eeffd1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8108/magpie-cli-linux-arm64"
      sha256 "61dfd8af51c85568e7c9e09fae6f4f706b9eea065783874a46aecfad5bdbe5b4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8108/magpie-cli-linux-amd64"
      sha256 "30927e424f6087b2d47a3299410b6a65209c58cebc01d6b56edb7fc3d6033a31"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
