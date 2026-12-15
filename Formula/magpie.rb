class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6512/magpie-cli-darwin-arm64"
      sha256 "6910134f4745b35433731eb04a612770c450463709ca1977b3f5043336370289"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6512/magpie-cli-darwin-amd64"
      sha256 "cd9029cff86b2d28be403e0abad9ff67d5e0d7da3e9131ebd2704a6387e0c62c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6512/magpie-cli-linux-arm64"
      sha256 "86f38fb0271b5e850f2015d50de0894c4eb595703e1d34609e49642b09d411fd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6512/magpie-cli-linux-amd64"
      sha256 "35733499a09a4e8cbcd345f1c6f498a433de360969db67d1beecffb9500577f6"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
