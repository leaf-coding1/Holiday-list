require "minitest/autorun"
require "open3"

class MainTest < Minitest::Test 
    def test_printing_correct
        input = "2\n0\n0\n0\n0\n0\nn\nexit\n"
        expectedOutput = <<~OUTPUT 
            How many nights are you there?
            How many pants?
            How many shorts?
            How many shoes do you need?
            How many jackets are you taking?
            How many swimmers are you taking?
            Do you need to bring breakfast? (Y/N)
            bring belt
            bring shampoo
            bring soap
            bring lip cream
            bring tooth brush
            bring tooth paste
            bring conditioner
            bring hair brush
            bring deodorant
            bring phone charger
            bring shaver
            bring towel
            number of undies is 2
            number of socks is 2
            number of shirts is 2
            bring pijamas
            bring panadol
            bring antibiotics
        OUTPUT
        stdout, stderr, status = Open3.capture3("ruby", "main.rb", stdin_data: input)
        assert_equal expectedOutput.inspect, stdout.inspect
    end
    def test_ticking_off_correct
        input = "2\n0\n0\n0\n0\n0\nn\nbelt\nshampoo\nsoap\nlip cream\ntooth brush\ntooth paste\nconditioner\nhair brush\ndeodorant\nphone charger\nshaver\ntowel\nundie\nsock\nshirt\npijama\npanadol\nantibiotics\nexit\n"
        expectedOutput = <<~OUTPUT
            How many nights are you there?
            How many pants?
            How many shorts?
            How many shoes do you need?
            How many jackets are you taking?
            How many swimmers are you taking?
            Do you need to bring breakfast? (Y/N)
            bring belt
            bring shampoo
            bring soap
            bring lip cream
            bring tooth brush
            bring tooth paste
            bring conditioner
            bring hair brush
            bring deodorant
            bring phone charger
            bring shaver
            bring towel
            number of undies is 2
            number of socks is 2
            number of shirts is 2
            bring pijamas
            bring panadol
            bring antibiotics

            bring shampoo
            bring soap
            bring lip cream
            bring tooth brush
            bring tooth paste
            bring conditioner
            bring hair brush
            bring deodorant
            bring phone charger
            bring shaver
            bring towel
            number of undies is 2
            number of socks is 2
            number of shirts is 2
            bring pijamas
            bring panadol
            bring antibiotics

            bring soap
            bring lip cream
            bring tooth brush
            bring tooth paste
            bring conditioner
            bring hair brush
            bring deodorant
            bring phone charger
            bring shaver
            bring towel
            number of undies is 2
            number of socks is 2
            number of shirts is 2
            bring pijamas
            bring panadol
            bring antibiotics

            bring lip cream
            bring tooth brush
            bring tooth paste
            bring conditioner
            bring hair brush
            bring deodorant
            bring phone charger
            bring shaver
            bring towel
            number of undies is 2
            number of socks is 2
            number of shirts is 2
            bring pijamas
            bring panadol
            bring antibiotics

            bring tooth brush
            bring tooth paste
            bring conditioner
            bring hair brush
            bring deodorant
            bring phone charger
            bring shaver
            bring towel
            number of undies is 2
            number of socks is 2
            number of shirts is 2
            bring pijamas
            bring panadol
            bring antibiotics

            bring tooth paste
            bring conditioner
            bring hair brush
            bring deodorant
            bring phone charger
            bring shaver
            bring towel
            number of undies is 2
            number of socks is 2
            number of shirts is 2
            bring pijamas
            bring panadol
            bring antibiotics

            bring conditioner
            bring hair brush
            bring deodorant
            bring phone charger
            bring shaver
            bring towel
            number of undies is 2
            number of socks is 2
            number of shirts is 2
            bring pijamas
            bring panadol
            bring antibiotics

            bring hair brush
            bring deodorant
            bring phone charger
            bring shaver
            bring towel
            number of undies is 2
            number of socks is 2
            number of shirts is 2
            bring pijamas
            bring panadol
            bring antibiotics

            bring deodorant
            bring phone charger
            bring shaver
            bring towel
            number of undies is 2
            number of socks is 2
            number of shirts is 2
            bring pijamas
            bring panadol
            bring antibiotics

            bring phone charger
            bring shaver
            bring towel
            number of undies is 2
            number of socks is 2
            number of shirts is 2
            bring pijamas
            bring panadol
            bring antibiotics

            bring shaver
            bring towel
            number of undies is 2
            number of socks is 2
            number of shirts is 2
            bring pijamas
            bring panadol
            bring antibiotics

            bring towel
            number of undies is 2
            number of socks is 2
            number of shirts is 2
            bring pijamas
            bring panadol
            bring antibiotics

            number of undies is 2
            number of socks is 2
            number of shirts is 2
            bring pijamas
            bring panadol
            bring antibiotics

            number of socks is 2
            number of shirts is 2
            bring pijamas
            bring panadol
            bring antibiotics

            number of shirts is 2
            bring pijamas
            bring panadol
            bring antibiotics

            bring pijamas
            bring panadol
            bring antibiotics

            bring panadol
            bring antibiotics

            bring antibiotics
            
        OUTPUT
        stdout, stderr, status = Open3.capture3("ruby", "main.rb", stdin_data: input)
        assert_equal expectedOutput.inspect, stdout.inspect
    end

    def test_ticking_off_with_extras
        input = "4\n1\n1\n1\n1\n1\nY\nbelt\nshampoo\nsoap\nlip cream\ntooth brush\ntooth paste\nconditioner\nhair brush\ndeodorant\nphone charger\nshaver\ntowel\nundie\nsock\nshirt\npijama\npanadol\nantibiotics\ncereal\nmilk\npant\nshort\nshoe\njacket\nbeach towel\nsun cream\nexit\n"
        expectedOutput = <<~OUTPUT
            How many nights are you there?
            How many pants?
            How many shorts?
            How many shoes do you need?
            How many jackets are you taking?
            How many swimmers are you taking?
            Do you need to bring breakfast? (Y/N)
            bring belt
            bring shampoo
            bring soap
            bring lip cream
            bring tooth brush
            bring tooth paste
            bring conditioner
            bring hair brush
            bring deodorant
            bring phone charger
            bring shaver
            bring towel
            number of undies is 4
            number of socks is 4
            number of shirts is 4
            bring pijamas
            bring panadol
            bring antibiotics
            bring cereal
            bring milk
            bring pant
            bring short
            bring shoes
            bring jacket
            bring beach towel
            bring sun cream

            bring shampoo
            bring soap
            bring lip cream
            bring tooth brush
            bring tooth paste
            bring conditioner
            bring hair brush
            bring deodorant
            bring phone charger
            bring shaver
            bring towel
            number of undies is 4
            number of socks is 4
            number of shirts is 4
            bring pijamas
            bring panadol
            bring antibiotics
            bring cereal
            bring milk
            bring pant
            bring short
            bring shoes
            bring jacket
            bring beach towel
            bring sun cream

            bring soap
            bring lip cream
            bring tooth brush
            bring tooth paste
            bring conditioner
            bring hair brush
            bring deodorant
            bring phone charger
            bring shaver
            bring towel
            number of undies is 4
            number of socks is 4
            number of shirts is 4
            bring pijamas
            bring panadol
            bring antibiotics
            bring cereal
            bring milk
            bring pant
            bring short
            bring shoes
            bring jacket
            bring beach towel
            bring sun cream

            bring lip cream
            bring tooth brush
            bring tooth paste
            bring conditioner
            bring hair brush
            bring deodorant
            bring phone charger
            bring shaver
            bring towel
            number of undies is 4
            number of socks is 4
            number of shirts is 4
            bring pijamas
            bring panadol
            bring antibiotics
            bring cereal
            bring milk
            bring pant
            bring short
            bring shoes
            bring jacket
            bring beach towel
            bring sun cream

            bring tooth brush
            bring tooth paste
            bring conditioner
            bring hair brush
            bring deodorant
            bring phone charger
            bring shaver
            bring towel
            number of undies is 4
            number of socks is 4
            number of shirts is 4
            bring pijamas
            bring panadol
            bring antibiotics
            bring cereal
            bring milk
            bring pant
            bring short
            bring shoes
            bring jacket
            bring beach towel
            bring sun cream

            bring tooth paste
            bring conditioner
            bring hair brush
            bring deodorant
            bring phone charger
            bring shaver
            bring towel
            number of undies is 4
            number of socks is 4
            number of shirts is 4
            bring pijamas
            bring panadol
            bring antibiotics
            bring cereal
            bring milk
            bring pant
            bring short
            bring shoes
            bring jacket
            bring beach towel
            bring sun cream

            bring conditioner
            bring hair brush
            bring deodorant
            bring phone charger
            bring shaver
            bring towel
            number of undies is 4
            number of socks is 4
            number of shirts is 4
            bring pijamas
            bring panadol
            bring antibiotics
            bring cereal
            bring milk
            bring pant
            bring short
            bring shoes
            bring jacket
            bring beach towel
            bring sun cream

            bring hair brush
            bring deodorant
            bring phone charger
            bring shaver
            bring towel
            number of undies is 4
            number of socks is 4
            number of shirts is 4
            bring pijamas
            bring panadol
            bring antibiotics
            bring cereal
            bring milk
            bring pant
            bring short
            bring shoes
            bring jacket
            bring beach towel
            bring sun cream

            bring deodorant
            bring phone charger
            bring shaver
            bring towel
            number of undies is 4
            number of socks is 4
            number of shirts is 4
            bring pijamas
            bring panadol
            bring antibiotics
            bring cereal
            bring milk
            bring pant
            bring short
            bring shoes
            bring jacket
            bring beach towel
            bring sun cream

            bring phone charger
            bring shaver
            bring towel
            number of undies is 4
            number of socks is 4
            number of shirts is 4
            bring pijamas
            bring panadol
            bring antibiotics
            bring cereal
            bring milk
            bring pant
            bring short
            bring shoes
            bring jacket
            bring beach towel
            bring sun cream

            bring shaver
            bring towel
            number of undies is 4
            number of socks is 4
            number of shirts is 4
            bring pijamas
            bring panadol
            bring antibiotics
            bring cereal
            bring milk
            bring pant
            bring short
            bring shoes
            bring jacket
            bring beach towel
            bring sun cream

            bring towel
            number of undies is 4
            number of socks is 4
            number of shirts is 4
            bring pijamas
            bring panadol
            bring antibiotics
            bring cereal
            bring milk
            bring pant
            bring short
            bring shoes
            bring jacket
            bring beach towel
            bring sun cream

            number of undies is 4
            number of socks is 4
            number of shirts is 4
            bring pijamas
            bring panadol
            bring antibiotics
            bring cereal
            bring milk
            bring pant
            bring short
            bring shoes
            bring jacket
            bring beach towel
            bring sun cream

            number of socks is 4
            number of shirts is 4
            bring pijamas
            bring panadol
            bring antibiotics
            bring cereal
            bring milk
            bring pant
            bring short
            bring shoes
            bring jacket
            bring beach towel
            bring sun cream

            number of shirts is 4
            bring pijamas
            bring panadol
            bring antibiotics
            bring cereal
            bring milk
            bring pant
            bring short
            bring shoes
            bring jacket
            bring beach towel
            bring sun cream

            bring pijamas
            bring panadol
            bring antibiotics
            bring cereal
            bring milk
            bring pant
            bring short
            bring shoes
            bring jacket
            bring beach towel
            bring sun cream

            bring panadol
            bring antibiotics
            bring cereal
            bring milk
            bring pant
            bring short
            bring shoes
            bring jacket
            bring beach towel
            bring sun cream

            bring antibiotics
            bring cereal
            bring milk
            bring pant
            bring short
            bring shoes
            bring jacket
            bring beach towel
            bring sun cream

            bring cereal
            bring milk
            bring pant
            bring short
            bring shoes
            bring jacket
            bring beach towel
            bring sun cream

            bring milk
            bring pant
            bring short
            bring shoes
            bring jacket
            bring beach towel
            bring sun cream

            bring pant
            bring short
            bring shoes
            bring jacket
            bring beach towel
            bring sun cream

            bring short
            bring shoes
            bring jacket
            bring beach towel
            bring sun cream

            bring shoes
            bring jacket
            bring beach towel
            bring sun cream

            bring jacket
            bring beach towel
            bring sun cream

            bring beach towel
            bring sun cream

            bring sun cream

        OUTPUT
        stdout, stderr, status = Open3.capture3("ruby", "main.rb", stdin_data: input)
        assert_equal expectedOutput.inspect, stdout.inspect
    end

    def test_ticking_off_with_2_extras
        input = "4\n2\n2\n2\n2\n2\nY\nbelt\nshampoo\nsoap\nlip cream\ntooth brush\ntooth paste\nconditioner\nhair brush\ndeodorant\nphone charger\nshaver\ntowel\nundie\nsock\nshirt\npijama\npanadol\nantibiotics\ncereal\nmilk\npant\nshort\nshoe\njacket\nbeach towel\nsun cream\nexit\n"
        expectedOutput = <<~OUTPUT
            How many nights are you there?
            How many pants?
            How many shorts?
            How many shoes do you need?
            How many jackets are you taking?
            How many swimmers are you taking?
            Do you need to bring breakfast? (Y/N)
            bring belt
            bring shampoo
            bring soap
            bring lip cream
            bring tooth brush
            bring tooth paste
            bring conditioner
            bring hair brush
            bring deodorant
            bring phone charger
            bring shaver
            bring towel
            number of undies is 4
            number of socks is 4
            number of shirts is 4
            bring pijamas
            bring panadol
            bring antibiotics
            bring cereal
            bring milk
            number of pants is 2
            number of shorts is 2
            number of shoes is 2
            number of jackets is 2
            bring beach towel
            bring sun cream

            bring shampoo
            bring soap
            bring lip cream
            bring tooth brush
            bring tooth paste
            bring conditioner
            bring hair brush
            bring deodorant
            bring phone charger
            bring shaver
            bring towel
            number of undies is 4
            number of socks is 4
            number of shirts is 4
            bring pijamas
            bring panadol
            bring antibiotics
            bring cereal
            bring milk
            number of pants is 2
            number of shorts is 2
            number of shoes is 2
            number of jackets is 2
            bring beach towel
            bring sun cream

            bring soap
            bring lip cream
            bring tooth brush
            bring tooth paste
            bring conditioner
            bring hair brush
            bring deodorant
            bring phone charger
            bring shaver
            bring towel
            number of undies is 4
            number of socks is 4
            number of shirts is 4
            bring pijamas
            bring panadol
            bring antibiotics
            bring cereal
            bring milk
            number of pants is 2
            number of shorts is 2
            number of shoes is 2
            number of jackets is 2
            bring beach towel
            bring sun cream

            bring lip cream
            bring tooth brush
            bring tooth paste
            bring conditioner
            bring hair brush
            bring deodorant
            bring phone charger
            bring shaver
            bring towel
            number of undies is 4
            number of socks is 4
            number of shirts is 4
            bring pijamas
            bring panadol
            bring antibiotics
            bring cereal
            bring milk
            number of pants is 2
            number of shorts is 2
            number of shoes is 2
            number of jackets is 2
            bring beach towel
            bring sun cream

            bring tooth brush
            bring tooth paste
            bring conditioner
            bring hair brush
            bring deodorant
            bring phone charger
            bring shaver
            bring towel
            number of undies is 4
            number of socks is 4
            number of shirts is 4
            bring pijamas
            bring panadol
            bring antibiotics
            bring cereal
            bring milk
            number of pants is 2
            number of shorts is 2
            number of shoes is 2
            number of jackets is 2
            bring beach towel
            bring sun cream

            bring tooth paste
            bring conditioner
            bring hair brush
            bring deodorant
            bring phone charger
            bring shaver
            bring towel
            number of undies is 4
            number of socks is 4
            number of shirts is 4
            bring pijamas
            bring panadol
            bring antibiotics
            bring cereal
            bring milk
            number of pants is 2
            number of shorts is 2
            number of shoes is 2
            number of jackets is 2
            bring beach towel
            bring sun cream

            bring conditioner
            bring hair brush
            bring deodorant
            bring phone charger
            bring shaver
            bring towel
            number of undies is 4
            number of socks is 4
            number of shirts is 4
            bring pijamas
            bring panadol
            bring antibiotics
            bring cereal
            bring milk
            number of pants is 2
            number of shorts is 2
            number of shoes is 2
            number of jackets is 2
            bring beach towel
            bring sun cream

            bring hair brush
            bring deodorant
            bring phone charger
            bring shaver
            bring towel
            number of undies is 4
            number of socks is 4
            number of shirts is 4
            bring pijamas
            bring panadol
            bring antibiotics
            bring cereal
            bring milk
            number of pants is 2
            number of shorts is 2
            number of shoes is 2
            number of jackets is 2
            bring beach towel
            bring sun cream

            bring deodorant
            bring phone charger
            bring shaver
            bring towel
            number of undies is 4
            number of socks is 4
            number of shirts is 4
            bring pijamas
            bring panadol
            bring antibiotics
            bring cereal
            bring milk
            number of pants is 2
            number of shorts is 2
            number of shoes is 2
            number of jackets is 2
            bring beach towel
            bring sun cream

            bring phone charger
            bring shaver
            bring towel
            number of undies is 4
            number of socks is 4
            number of shirts is 4
            bring pijamas
            bring panadol
            bring antibiotics
            bring cereal
            bring milk
            number of pants is 2
            number of shorts is 2
            number of shoes is 2
            number of jackets is 2
            bring beach towel
            bring sun cream

            bring shaver
            bring towel
            number of undies is 4
            number of socks is 4
            number of shirts is 4
            bring pijamas
            bring panadol
            bring antibiotics
            bring cereal
            bring milk
            number of pants is 2
            number of shorts is 2
            number of shoes is 2
            number of jackets is 2
            bring beach towel
            bring sun cream

            bring towel
            number of undies is 4
            number of socks is 4
            number of shirts is 4
            bring pijamas
            bring panadol
            bring antibiotics
            bring cereal
            bring milk
            number of pants is 2
            number of shorts is 2
            number of shoes is 2
            number of jackets is 2
            bring beach towel
            bring sun cream

            number of undies is 4
            number of socks is 4
            number of shirts is 4
            bring pijamas
            bring panadol
            bring antibiotics
            bring cereal
            bring milk
            number of pants is 2
            number of shorts is 2
            number of shoes is 2
            number of jackets is 2
            bring beach towel
            bring sun cream

            number of socks is 4
            number of shirts is 4
            bring pijamas
            bring panadol
            bring antibiotics
            bring cereal
            bring milk
            number of pants is 2
            number of shorts is 2
            number of shoes is 2
            number of jackets is 2
            bring beach towel
            bring sun cream

            number of shirts is 4
            bring pijamas
            bring panadol
            bring antibiotics
            bring cereal
            bring milk
            number of pants is 2
            number of shorts is 2
            number of shoes is 2
            number of jackets is 2
            bring beach towel
            bring sun cream

            bring pijamas
            bring panadol
            bring antibiotics
            bring cereal
            bring milk
            number of pants is 2
            number of shorts is 2
            number of shoes is 2
            number of jackets is 2
            bring beach towel
            bring sun cream

            bring panadol
            bring antibiotics
            bring cereal
            bring milk
            number of pants is 2
            number of shorts is 2
            number of shoes is 2
            number of jackets is 2
            bring beach towel
            bring sun cream

            bring antibiotics
            bring cereal
            bring milk
            number of pants is 2
            number of shorts is 2
            number of shoes is 2
            number of jackets is 2
            bring beach towel
            bring sun cream

            bring cereal
            bring milk
            number of pants is 2
            number of shorts is 2
            number of shoes is 2
            number of jackets is 2
            bring beach towel
            bring sun cream

            bring milk
            number of pants is 2
            number of shorts is 2
            number of shoes is 2
            number of jackets is 2
            bring beach towel
            bring sun cream

            number of pants is 2
            number of shorts is 2
            number of shoes is 2
            number of jackets is 2
            bring beach towel
            bring sun cream

            number of shorts is 2
            number of shoes is 2
            number of jackets is 2
            bring beach towel
            bring sun cream

            number of shoes is 2
            number of jackets is 2
            bring beach towel
            bring sun cream

            number of jackets is 2
            bring beach towel
            bring sun cream

            bring beach towel
            bring sun cream

            bring sun cream

        OUTPUT
        stdout, stderr, status = Open3.capture3("ruby", "main.rb", stdin_data: input)
        assert_equal expectedOutput.inspect, stdout.inspect
    end
end