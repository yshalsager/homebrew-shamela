cask "shamela" do
  version "1448.13"
  sha256 "aef71c55a20f97312084f4f83733cc894408839303b5c9e27ff52c97e0c122d2"

  url "https://dev.shamela.ws/downloads/shamela-mac-#{version}.dmg",
      referer:    "https://shamela.ws/page/download",
      user_agent: :fake
  name "المكتبة الشاملة"
  desc "Searchable library of Islamic books and research"
  homepage "https://shamela.ws/"

  livecheck do
    url "https://shamela.ws/page/download", user_agent: :fake
    regex(/href=.*?shamela[._-]mac[._-]v?(\d+(?:\.\d+)+)\.dmg/i)
  end

  depends_on :macos

  app "المكتبة الشاملة.app"
end
