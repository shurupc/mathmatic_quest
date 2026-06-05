def solution(quest)
    x_position = quest.rindex("x")
    b = ""
    x = 0
    x1 = 0
    x2 = 0
    while true
        x_position = x_position - 1
        b = quest[x_position] + b
        if quest[x_position] == "+"
            b.to_i
            break
        elsif quest[x_position] == "-"
            b = b.to_i
            break
        end
    end
    x2_position = quest.index("x")
    a = ""
    while true
        x2_position = x2_position - 1
        a = quest[x2_position] + a
        if x2_position == 0
            break
        end
    end
    c_position = quest.rindex("x")
    c = ""
    while true
        c_position = c_position + 1
        c = c + quest[c_position]
        if quest[c_position] == "="
            c = c.delete("=")
            c.to_i
            break
        end
    end
    a = a.to_i
    b = b.to_i
    c = c.to_i
    d = 0
    d = b**2-(4*a*c)
    if d < 0
        puts "решений нет"
    elsif d == 0
        x = -b / (2*a)
    elsif d > 0
        x1 = (-b+Math.sqrt(d))/ (2*a)
        x2 = (-b-Math.sqrt(d)) / (2*a)
        puts "x1 = #{x1}"
        puts "x2 = #{x2}"
    end
end 
puts solution("+1x^2-2x+5=0")