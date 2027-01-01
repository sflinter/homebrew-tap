class BanktivitySwiftMcp < Formula
  desc "MCP server and CLI for Banktivity personal finance vaults"
  homepage "https://github.com/sflinter/banktivity-swift-mcp"
  url "https://github.com/aasandi/banktivity-swift-mcp/archive/b6fba58cd25633a4f3d29f98758351cebc17dfb7.tar.gz"
  version "0.19.0"
  sha256 "127dd12e50e1d854688f2d874ea3343c5086133ddfaa6ce8341966f33c5b2200"
  license "MIT"

  depends_on xcode: ["15.0", :build]
  depends_on :macos

  def install
    system "swift", "build", "--configuration", "release", "--product", "banktivity-cli"
    system "swift", "build", "--configuration", "release", "--product", "banktivity-mcp"
    bin.install ".build/release/banktivity-cli"
    bin.install ".build/release/banktivity-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/banktivity-cli --version")
  end
end
