class FastDeviceUse < Formula
  desc "Operate other phones, tablets and computers fast (CLI, HTTP and MCP server)"
  homepage "https://github.com/bamin0422/fast-device-use"
  version "0.4.1"
  license "MIT"

  bottle do
    root_url "https://github.com/bamin0422/fast-device-use/releases/download/v0.4.1"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "2128e28418936d1381f1b651d8694c3cb36485a9b0ada1742296b0ede40d21a4"
    sha256 cellar: :any_skip_relocation, sequoia: "dcda5c59bbce144c16714def497261750dc4698be6c599bb5603127ec891afce"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "9b21598a0c08f5bdbeb441294f2446d843207ce647dcbf41ca6a0574d26565bc"
  end

  # native/bin 의 스트림·커서 도우미가 macOS 15.0 이상용으로 빌드된다.
  depends_on macos: :sequoia

  on_macos do
    on_arm do
      url "https://github.com/bamin0422/fast-device-use/releases/download/v0.4.1/fast-device-use-macos-arm64.tar.gz"
      sha256 "fe0d3f7447b07fe28a9aaf9ae671d207bdc71360aedb5799715d80ff1ad93a77"
    end
    on_intel do
      url "https://github.com/bamin0422/fast-device-use/releases/download/v0.4.1/fast-device-use-macos-x64.tar.gz"
      sha256 "e60fd98a0d0a5ce1e08b5e7296097ee36c63511f7c3f20e5a93c26db0a91018f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/bamin0422/fast-device-use/releases/download/v0.4.1/fast-device-use-linux-x64.tar.gz"
      sha256 "15d40727e5490ae3cea43020b9b0c02a39695ad49c7fa0914b12ad74ace0c12f"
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
