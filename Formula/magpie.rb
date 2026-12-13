class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6406/magpie-cli-darwin-arm64"
      sha256 "afb6481bdabb627a76517043d762491c49ca644bf467b76893ab209d82fb24ce"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6406/magpie-cli-darwin-amd64"
      sha256 "a394663422099dce5f3e202e983fb77676c21afd5b54f4b4c9e032b027464f10"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6406/magpie-cli-linux-arm64"
      sha256 "91803e7c4122375e2bbbc0db20e3abcdfd945735f0b9d985c5c568a916370d9d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6406/magpie-cli-linux-amd64"
      sha256 "2de2250a63190d3a23cea6644200ed69edf2a52a50dc2c925368bf610f46a0a4"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
