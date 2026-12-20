class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6908/magpie-cli-darwin-arm64"
      sha256 "5713fc572b1a8f46e34bd9cd632ee60a53d0f9311d2e68dd0a36688c14fb38de"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6908/magpie-cli-darwin-amd64"
      sha256 "825ec5463bf9a09bc9650af884264e3a9880dd33b1c75b28c0ff76a32fa46727"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6908/magpie-cli-linux-arm64"
      sha256 "c418c4188456d9ed9b472be09303cad49eb916ccd7d2e22e5dc6d401ed99bfb3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6908/magpie-cli-linux-amd64"
      sha256 "916a5685dd02ac3e95b265ec412a6e9dc647cdd14ca40f1a1f5d7171a5d24273"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
