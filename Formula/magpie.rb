class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5553/magpie-cli-darwin-arm64"
      sha256 "1af01a9361616dcc1f3dee7a77303e550f7c94487d12e6fe2682ca46fed124c6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5553/magpie-cli-darwin-amd64"
      sha256 "3167ca2d3bdb657ea0a3d34563e9c6ad26f31fbb88f1c2bd68e7468a829511f0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5553/magpie-cli-linux-arm64"
      sha256 "8b463313ddb0821de8e64e2cdd9ae01b26701184b558e092db2c92d052b27db1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5553/magpie-cli-linux-amd64"
      sha256 "6b194232601d270bd2b0264ebb854a986eb0d41641c3a18c49ec2b8b116c88ca"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
