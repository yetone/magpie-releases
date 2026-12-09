class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5983/magpie-cli-darwin-arm64"
      sha256 "7d35e930f1ea0936f0ca6d7f3e20c86ddc7cdc9dea24deebcdc06adb42e43fb5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5983/magpie-cli-darwin-amd64"
      sha256 "40e0bc722e8c415310ac3993595485aa5edaedc14c1154b4de37f1dba6a2f966"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5983/magpie-cli-linux-arm64"
      sha256 "b10aca6202507417e5bf771fcb1e6dd3ef296b0201af97bb49a13bc56730096b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5983/magpie-cli-linux-amd64"
      sha256 "e3dd7f79ebb781ad28fbf5f32f1384a890fe1a8aa2984cdb836e1532858a4865"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
