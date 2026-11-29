class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5131/magpie-cli-darwin-arm64"
      sha256 "e2751d0bd301d68ae255e11f8cb72de7ca4f4bb5f3c611967120c7868d797bff"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5131/magpie-cli-darwin-amd64"
      sha256 "9e17483735e5ba4a1417cdbaaf0eac2e11bdf0e0f388b8d581125d9607e7d79c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5131/magpie-cli-linux-arm64"
      sha256 "8690539ccda90b69f6a3f67222c32e83984254216a8fc9318153bccbd11f48e9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5131/magpie-cli-linux-amd64"
      sha256 "b7d423ea4aeb0e28aa0aa9c6fb34fbd0e951047eaf1b4cf891680f298d805721"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
