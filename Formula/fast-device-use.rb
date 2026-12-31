class FastDeviceUse < Formula
  desc "Operate other phones, tablets and computers fast (CLI, HTTP and MCP server)"
  homepage "https://github.com/bamin0422/fast-device-use"
  version "0.4.0"
  license "MIT"

  bottle do
    root_url "https://github.com/bamin0422/fast-device-use/releases/download/v0.4.0"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "71cdbb9af37d1ecfdb815f792efa0af97bd70b4af06c26abbdf62c1a2b1b349a"
    sha256 cellar: :any_skip_relocation, sequoia: "4dbc95742db2a7c202250ce244fbbc18a5e2c18e695247eaaffe4fef2bdbe30d"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "b20f7b311fc9247ece8a6702d7707432c2462d4c8b9d7e5858a6880a706fe215"
  end

  # native/bin 의 스트림·커서 도우미가 macOS 15.0 이상용으로 빌드된다.
  depends_on macos: :sequoia

  on_macos do
    on_arm do
      url "https://github.com/bamin0422/fast-device-use/releases/download/v0.4.0/fast-device-use-macos-arm64.tar.gz"
      sha256 "ecfa3df3573e192fc7330fab3a42622247fdad95c1168fc042fc253ebce73d4e"
    end
    on_intel do
      url "https://github.com/bamin0422/fast-device-use/releases/download/v0.4.0/fast-device-use-macos-x64.tar.gz"
      sha256 "3973990f87d9fc4c89f6b9bed09a0af26f93d5c988df9a596f0860522036d9aa"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/bamin0422/fast-device-use/releases/download/v0.4.0/fast-device-use-linux-x64.tar.gz"
      sha256 "1d5e129ca389a3a46d8e893738ccdfd0f22c4bea0b49636d9c74a9a40240dc61"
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
