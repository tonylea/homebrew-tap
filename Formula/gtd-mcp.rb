class GtdMcp < Formula
  desc "MCP server for Getting Things Done in OmniFocus"
  homepage "https://github.com/tonylea/gtd-mcp"
  url "https://github.com/tonylea/gtd-mcp/releases/download/v0.1.0/gtd-0.1.0.tgz"
  sha256 "98ea050ceceda233114e480435f65e9ff35592f0c37555d633976582915de423"

  depends_on :macos
  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    initialize_request = {
      jsonrpc: "2.0",
      id:      1,
      method:  "initialize",
      params:  {
        protocolVersion: "2025-06-18",
        capabilities:    {},
        clientInfo:      { name: "brew-test", version: "1.0" },
      },
    }
    response = JSON.parse(pipe_output(bin/"gtd", "#{JSON.generate(initialize_request)}\n", 0))
    assert_equal "gtd", response.dig("result", "serverInfo", "name")
    assert_equal version.to_s, response.dig("result", "serverInfo", "version")
  end
end
