class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6635/magpie-cli-darwin-arm64"
      sha256 "ebc0d767b1ee4e5d094e45a8df52c57ec0d67ccd8fdacf9c91b128a39dd46875"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6635/magpie-cli-darwin-amd64"
      sha256 "b719232122027b1472dbfa1868a4fea437dfa7e1e0928ac3d0879d9e4c229828"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6635/magpie-cli-linux-arm64"
      sha256 "f5ebdbb1344499cc85214829aaf26d8fd985909e12d6bb157ec61cb62057ccb5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6635/magpie-cli-linux-amd64"
      sha256 "70523bd98815db641aa79aa4995e273cab26c8c30ed0ad6b88d0313919aa5b2d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
