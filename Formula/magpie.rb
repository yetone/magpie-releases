class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6698/magpie-cli-darwin-arm64"
      sha256 "6047a72ecaff8d177a148c103cc4a6c75214bdc45098be1537a21ea85957a4f4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6698/magpie-cli-darwin-amd64"
      sha256 "55647c41991eb6615f24db32889f5983ded87e5769338fa5f80751196b9b3c0e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6698/magpie-cli-linux-arm64"
      sha256 "a50351828ce0d7c5fc1ce6387655c6cb842b6d934c8e7197f492d90ba859e76f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6698/magpie-cli-linux-amd64"
      sha256 "6562051225ae5971972dfcb121b527db624d30ffc435203c7a76914f2f21fe03"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
