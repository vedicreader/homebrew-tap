cask "valmiki" do
  version "0.1.1"
  sha256 "3e86f85e1291cba955ca2092db4006221939d077f3f354734b99b375b677e14b"

  url "https://github.com/vedicreader/valmiki/releases/download/mac-v#{version}/Valmiki-#{version}.zip"
  name "Valmiki"
  desc "Personal assistant that answers, researches, writes and runs code, and schedules work"
  homepage "https://github.com/vedicreader/valmiki"

  livecheck do
    url :url
    regex(/^mac-v?(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe
  # the app gets Python and the valmiki packages with uv on its first launch
  depends_on formula: "uv"

  app "Valmiki.app"

  uninstall quit: "dev.vedicreader.valmiki"

  # ~/.valmiki holds the bots and chats, and `valmiki serve` shares it, so zap keeps it
  zap trash: [
    "~/Library/Application Support/valmiki",
    "~/Library/Caches/valmiki",
    "~/Library/Preferences/dev.vedicreader.valmiki.plist",
    "~/Library/WebKit/dev.vedicreader.valmiki",
  ]
end
