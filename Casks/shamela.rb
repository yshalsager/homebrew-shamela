cask "shamela" do
  version "1448.12"
  sha256 "cabd2e33f855fe4b4f4c756b14e42b1fa0bf7c21014097af90143f0b8bbe8837"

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
