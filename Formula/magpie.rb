class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5142/magpie-cli-darwin-arm64"
      sha256 "c79d1a873dd209c245df0614b5ee624a430e4436fc10a73b70bacc1363a65171"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5142/magpie-cli-darwin-amd64"
      sha256 "c37b7a84c61fc8d68d9216ea3161490d21fb9cf3077ac06472483276b86aa907"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5142/magpie-cli-linux-arm64"
      sha256 "ac2bc5f7fa3469427a8a5fb4abc8c9a333fd33df35caa72fbdb7257bc4cb44d7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5142/magpie-cli-linux-amd64"
      sha256 "729b56e79dfdd83f2a9c5b974cede24ffe20c4cc33c76c22bdc4ee7384b43adc"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
