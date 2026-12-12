# typed: false
# frozen_string_literal: true

# Rendered by streamnative/oss-release (SNIP-198) from templates/homebrew/snmcp.rb. Do not edit by hand.
class Snmcp < Formula
  desc "StreamNative MCP Server (snmcp)"
  homepage "https://streamnative.io/"
  version "0.2.3"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/streamnative/streamnative-mcp-server/releases/download/v0.2.3/streamnative-mcp-server_Darwin_x86_64.tar.gz"
      sha256 "a36326bca3e0f4bb7c0ed2ab11e83bd0084df57ea46c1f79649b9437e551eda1"

      def install
        bin.install "snmcp"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/streamnative/streamnative-mcp-server/releases/download/v0.2.3/streamnative-mcp-server_Darwin_arm64.tar.gz"
      sha256 "90a58477d39a1fb22cb461fdc93885f9b9d43b77d29cade96e8b19db5f1c00bb"

      def install
        bin.install "snmcp"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/streamnative/streamnative-mcp-server/releases/download/v0.2.3/streamnative-mcp-server_Linux_x86_64.tar.gz"
      sha256 "9905453e52eead1c06913d3a71a93c42e3633d314f5ed6c05299a9612d81e84e"

      def install
        bin.install "snmcp"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/streamnative/streamnative-mcp-server/releases/download/v0.2.3/streamnative-mcp-server_Linux_arm64.tar.gz"
      sha256 "b4b659191214411515d992725fbee1abad93e5189766cde4c47092ed3632411b"

      def install
        bin.install "snmcp"
      end
    end
  end
end
