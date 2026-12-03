class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5469/magpie-cli-darwin-arm64"
      sha256 "a1fc559191c8838124db4d758fdb344a74e0aab48dccd62e2ba6e30a934062fe"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5469/magpie-cli-darwin-amd64"
      sha256 "519edcdf0154bdc35b41366576c7bb628beb9962241a1cd16acfd1b2e05e4f34"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5469/magpie-cli-linux-arm64"
      sha256 "0e88bd8edc0e35260ea6ebece5377d37066888e7b8a50f38e6f73176cfc2bafa"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5469/magpie-cli-linux-amd64"
      sha256 "2f969b1504113d8abe967892476ff5b4a2e67036dd4aba53ef54d578c17f5856"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
