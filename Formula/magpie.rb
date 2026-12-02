class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5440/magpie-cli-darwin-arm64"
      sha256 "9ef36b5b80f79b9cb006d5ab14f89b47bdc9ad4a55255a99e109fbdfd5e8ad85"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5440/magpie-cli-darwin-amd64"
      sha256 "5756586d3b8b512065dc19b4b5a0c640edbcc73d0a1e892b7af2ca654899be8f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5440/magpie-cli-linux-arm64"
      sha256 "b16df3e20f837ec0ffafc933be52b20c1f117e3172cbd71131a088be07599064"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5440/magpie-cli-linux-amd64"
      sha256 "79a6ee88b4684de29d8879b706b721d56088b9a4581be86c459fa294e74cd7c9"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
