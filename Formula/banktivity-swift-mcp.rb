class BanktivitySwiftMcp < Formula
  desc "MCP server and CLI for Banktivity personal finance vaults"
  homepage "https://github.com/sflinter/banktivity-swift-mcp"
  url "https://github.com/sflinter/banktivity-swift-mcp/releases/download/v0.19.0/banktivity-swift-mcp-v0.19.0-macos-universal.tar.gz"
  version "0.19.0"
  sha256 "6908f690b755fb32520195247e8ae5879d05eebe413e6c36edf5d0625cdf93a8"
  license "MIT"

  depends_on :macos

  def install
    bin.install "banktivity-cli"
    bin.install "banktivity-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/banktivity-cli --version")
  end
end
