class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7396/magpie-cli-darwin-arm64"
      sha256 "5e440943b93c7dfd58c3d7e1a2f48d6b35fa61fa6b700cfa0acac9146152627d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7396/magpie-cli-darwin-amd64"
      sha256 "e183a0caf55f40a9efab3b614017a5ea08b091b33fe2268bc669e47dcecd9a5a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7396/magpie-cli-linux-arm64"
      sha256 "9936ba01fa69153e5a016e1901f141229300c34290c5f7fa20e9a44baf5c7155"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7396/magpie-cli-linux-amd64"
      sha256 "8cb74424b936ab1b9024d404a148343d38e5777e53dfefdebdd2c819583ec36a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
