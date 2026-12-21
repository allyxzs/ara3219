require "./spec_helper"

describe Ara3219 do
  it "calculates the deterministic demo" do
    r = Ara3219.demo
    r[0].should be_close(230.1, 0.01)
    r[1].should be_close(105.0, 0.01)
    r[2].should be_close(177.0, 0.01)
    r[3].should be_close(115.05, 0.01)
  end

  it "applies the variant factor" do
    Ara3219.calculate(72.0, 3.0, 35.0, 30.0, 3)[0].should be_close(333.645, 0.01)
  end

  it "rejects negative inputs and bad variants" do
    expect_raises(ArgumentError) { Ara3219.calculate(-1.0, 1.0, 1.0, 1.0) }
    expect_raises(ArgumentError) { Ara3219.calculate(1.0, 1.0, 1.0, 1.0, 9) }
  end

  it "serves a trilingual page (EN default, PT, ES) with a saved preference" do
    page = Ara3219::PAGE
    page.should contain(%("en"))
    page.should contain(%("pt"))
    page.should contain(%("es"))
    page.should contain("localStorage")
    page.should contain("data-lang=\"pt\"")
    page.should contain("data-lang=\"es\"")
    page.should contain(Ara3219::NAME_PT)
    page.should contain(Ara3219::NAME_ES)
  end

  it "ships three linked READMEs" do
    File.read("README.md").should contain("README.pt-BR.md")
    File.read("README.md").should contain("README.es.md")
    File.exists?("README.pt-BR.md").should be_true
    File.exists?("README.es.md").should be_true
  end

  it "renders a deterministic chart" do
    Ara3219.grafico_svg.should eq(Ara3219.grafico_svg)
    Ara3219.grafico_svg.should contain("<svg")
  end
end
