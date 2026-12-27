class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7862/magpie-cli-darwin-arm64"
      sha256 "5fc0d5a3bc895a57c78f7a499a01a86b8b7dbd06d87b97e7c87b9d982ce8829e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7862/magpie-cli-darwin-amd64"
      sha256 "c7dd0c5691c1a59bdbf00f678b5542bd82893926de8b95f03b931660e7f187c1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7862/magpie-cli-linux-arm64"
      sha256 "477a51d8976b461deeb4c5ca81ecd5d362248130ece02e8a4743197abde074bc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7862/magpie-cli-linux-amd64"
      sha256 "c5ea448203afe03c221e22a8ad9643ca04967fce78cc3ce44c023d3576f22aa3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
