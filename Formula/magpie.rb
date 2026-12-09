class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6056/magpie-cli-darwin-arm64"
      sha256 "e47eb6c7e1b5509bc168840a10a291de08683fe543b30934ec103b2669b6c021"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6056/magpie-cli-darwin-amd64"
      sha256 "373c07e1e4d156910bc50494c663a09964380a14abf8ca5113b91ed4a511e0b6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6056/magpie-cli-linux-arm64"
      sha256 "49419af3b9de947256759861c900297700308130e05190014c160abd29279b9c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6056/magpie-cli-linux-amd64"
      sha256 "ee037bfdad51a9ff34130e9bfdc86171f77b4e6584e740839db28de4c97a7eb4"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
