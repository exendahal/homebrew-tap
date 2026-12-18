class AiUsageWidget < Formula
  desc "Tray widget for Claude and Codex plan usage"
  homepage "https://github.com/exendahal/ai-usage-widget"
  version "1.3.0"
  url "https://github.com/exendahal/ai-usage-widget/releases/download/v#{version}/AiUsageWidget-linux-x64-#{version}.tar.gz"
  sha256 "9fb2388b2195d98de4c5622bfb8f9024d495b52a55a6d856217fa52b9f26c6f6"

  depends_on arch: :x86_64
  depends_on :linux

  def install
    bin.install "AiUsageWidget" => "ai-usage-widget"
  end
end
