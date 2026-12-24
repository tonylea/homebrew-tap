class GtdMcp < Formula
  desc "MCP server for Getting Things Done in OmniFocus"
  homepage "https://github.com/tonylea/gtd-mcp"
  url "https://github.com/tonylea/gtd-mcp/releases/download/v0.1.0/gtd-0.1.0.tgz"
  sha256 "98ea050ceceda233114e480435f65e9ff35592f0c37555d633976582915de423"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_predicate bin/"gtd", :executable?
  end
end
