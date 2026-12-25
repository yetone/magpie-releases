class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7564/magpie-cli-darwin-arm64"
      sha256 "779aafb0df5b3e51dd491183d91113bcc6a300f92a5b81e4091c11d8e2f4a546"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7564/magpie-cli-darwin-amd64"
      sha256 "b24cd3711b0e9bb8410ff7453da764e00203d07cf859a36b7a21349fcdcbcc62"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7564/magpie-cli-linux-arm64"
      sha256 "5eafc4bd834d3b64cd583444848802af37889ef91e668a9cd03d4d7ed4742248"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7564/magpie-cli-linux-amd64"
      sha256 "47ad687c6b1478cd5a49a37af23792dce14eb5247be7f2b380dd355ece1039f8"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
