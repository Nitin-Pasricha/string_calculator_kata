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
  end
end