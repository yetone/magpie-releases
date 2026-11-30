class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5221/magpie-cli-darwin-arm64"
      sha256 "573359923657efc4a5cd529cebe645432123ec9e964b1630401458bcfca6d79a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5221/magpie-cli-darwin-amd64"
      sha256 "e96c3070fc133c3a801e31e03aef941ca68b7257aa39cd6779b5d50f370afd4a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5221/magpie-cli-linux-arm64"
      sha256 "c8a9bfa9afdd70be0b23f9efc3cef559bef976f3ba2046419703bd3ba8ad64dc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5221/magpie-cli-linux-amd64"
      sha256 "83271cc2437e1a7b3b72f3249a2ea4b7e63023f181955a36e871b8c230b0dba2"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
