class FastDeviceUse < Formula
  desc "Operate other phones, tablets and computers fast (CLI, HTTP and MCP server)"
  homepage "https://github.com/bamin0422/fast-device-use"
  version "0.3.0"
  license "MIT"

  bottle do
    root_url "https://github.com/bamin0422/fast-device-use/releases/download/v0.3.0"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "bd6ae128b8a097b6f5a58d497e039c61ef07e5e31d347ded229487275139a148"
    sha256 cellar: :any_skip_relocation, sequoia: "8733192767bffacfe4f8a83b00fe888de96f7852cc345662f7d44c26e591b94b"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "694a0fa56814dd52394cf234b32117d858bf3b5ae1b6d83d3418a118f57a161f"
  end

  # native/bin 의 스트림·커서 도우미가 macOS 15.0 이상용으로 빌드된다.
  depends_on macos: :sequoia

  on_macos do
    on_arm do
      url "https://github.com/bamin0422/fast-device-use/releases/download/v0.3.0/fast-device-use-macos-arm64.tar.gz"
      sha256 "d71c5a4e3acdcc41f254fcf3f9ddc44b3a81f3ea977012f0a00f1bd0035f64f1"
    end
    on_intel do
      url "https://github.com/bamin0422/fast-device-use/releases/download/v0.3.0/fast-device-use-macos-x64.tar.gz"
      sha256 "b4b6f9bc56fbe7c912aa86c01f11627e7def0772016817bed2a4c7a79f15bdae"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/bamin0422/fast-device-use/releases/download/v0.3.0/fast-device-use-linux-x64.tar.gz"
      sha256 "bfbf0c627a50cc1004e5e291c6a56d4f3883b99fe9ed46163aa5b5f0d1063bcd"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"fast-device-use"
  end

  def caveats
    <<~EOS
      On macOS, allow Screen Recording and Accessibility for your terminal on first run.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fast-device-use --version")
  end
end
