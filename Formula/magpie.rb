class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6218/magpie-cli-darwin-arm64"
      sha256 "1d1bd8faabc0dae537fc0ca7aa765cd7667842fe2003708bcc989d7028ea7e8a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6218/magpie-cli-darwin-amd64"
      sha256 "c474a93ac238fb2cfc7f737ca785759b53d950b523487ea097e6c52573a89b3e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6218/magpie-cli-linux-arm64"
      sha256 "e6508530e97af8b0339d05269fd1e97f3eb475e039488de97bc1d175ccc87444"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6218/magpie-cli-linux-amd64"
      sha256 "8082b4ea515282690878eeb9583af47836548e813b212bfd54e223ad97f140c4"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
