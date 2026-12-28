class GtdMcp < Formula
  desc "MCP server for Getting Things Done in OmniFocus"
  homepage "https://github.com/tonylea/gtd-mcp"
  url "https://github.com/tonylea/gtd-mcp/releases/download/v1.0.0/gtd-1.0.0.tgz"
  sha256 "9766adca879f1797230c7878934ba448047e403683abe23ddd191c55ca88796d"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_predicate bin/"gtd", :executable?
  end
end
