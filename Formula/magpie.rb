class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5228/magpie-cli-darwin-arm64"
      sha256 "3ed466cb30310df1cc32148c4b87957e608d9b5768f2c11aad522e3f32019a9a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5228/magpie-cli-darwin-amd64"
      sha256 "1709f3932381b7baad20cd9adbf58bc472c6d193284fbf264f9fa5d7864a8323"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5228/magpie-cli-linux-arm64"
      sha256 "88422ecbfc5b741440373b84d12d592e147cc06cea29ca76e00ae765b91839d3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5228/magpie-cli-linux-amd64"
      sha256 "f555a33cb7ea7b829261f18139d816df99362ac0383a46c954d373511e5c7a59"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
