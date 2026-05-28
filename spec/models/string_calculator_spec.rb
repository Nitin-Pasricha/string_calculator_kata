require "rails_helper"

RSpec.describe "StringCalculator", type: :model do
  describe ".add" do
    it "returns 0 for an empty string" do
      expect(StringCalculator.add("")).to eq(0)
    end
    it "returns the same number for a single number passed as a string" do
      expect(StringCalculator.add("1")).to eq(1)
    end

    it "returns the sum of numbers passed as a string" do
      expect(StringCalculator.add("1,2")).to eq(3)
      expect(StringCalculator.add("1,2,3")).to eq(6)
    end

    it "returns the sum of numbers passed as a string with newlines or commas or both" do
      expect(StringCalculator.add("1\n2,3")).to eq(6)
      expect(StringCalculator.add("1\n2\n3")).to eq(6)
      expect(StringCalculator.add("1,2\n3")).to eq(6)
    end

    it "returns the sum of numbers passed as a string with a custom delimiter" do
      expect(StringCalculator.add("//;\n1;2")).to eq(3)
      expect(StringCalculator.add("//;\n1;2;3")).to eq(6)
      expect(StringCalculator.add("//?\n1?2?3")).to eq(6)
    end

    it "throws an error if the string contains a negative number" do
      expect { StringCalculator.add("1,-2") }.to raise_error("Negatives not allowed: -2")
      expect { StringCalculator.add("1,-2,-3") }.to raise_error("Negatives not allowed: -2,-3")
    end

    it "ignores numbers greater than 1000" do
      expect(StringCalculator.add("1001")).to eq(0)
      expect(StringCalculator.add("1,1001")).to eq(1)
    end

    it "can handle a custom delimiter of any length" do
      expect(StringCalculator.add("//[***]\n1***2***3")).to eq(6)
      expect(StringCalculator.add("//[*****]\n1*****2*****3")).to eq(6)
    end

    it "can handle multiple custom delimiters" do
      expect(StringCalculator.add("//[*][%]\n1*2%3")).to eq(6)
      expect(StringCalculator.add("//[--][??]\n4--5??6")).to eq(15)
    end
  end

  describe ".get_add_invoked_count" do
    before do
      StringCalculator.reset_add_invoked_count
    end
    it "returns 0 if the add method has not been invoked" do
      expect(StringCalculator.get_add_invoked_count).to eq(0)
    end
    it "returns 1 if the add method has been invoked" do
      StringCalculator.add("1,2")
      expect(StringCalculator.get_add_invoked_count).to eq(1)
    end
    it "returns 2 if the add method has been invoked twice" do
      StringCalculator.add("1,2")
      StringCalculator.add("3,4")
      expect(StringCalculator.get_add_invoked_count).to eq(2)
    end
  end

  describe ".reset_add_invoked_count" do
    it "resets the add invoked count to 0" do
      StringCalculator.add("1,2")
      StringCalculator.reset_add_invoked_count
      expect(StringCalculator.get_add_invoked_count).to eq(0)
    end
  end
end