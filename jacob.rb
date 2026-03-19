class Jacob
    def not_null(arr) 
        i = 0
        while(arr[i] == 0)
            i += 1
        end
        return i
    end 

    def prepare(matrix)
        matrix = matrix.each_with_index do | sub_matrix, i |
            line = sub_matrix.map{|m| - m.to_f / sub_matrix[i].to_f}
            line.delete_at i   
            #puts line.to_s
            matrix[i] = line
        end
        return matrix
    end

    def iterate(matrix, parameter)
        new_matrix = matrix.map(&:clone)
        matrix.each_with_index do | sub_matrix, i |
            sub_matrix.each_with_index do | element, j |
                new_matrix[i][j] *= parameter[i]
            end
            new_matrix[i].to_s
        end
        return new_matrix
    end

    def extract_res(matrix)
        res = []
        matrix.each_with_index do | sub_matrix, i |
            sub_matrix.each_with_index do | element, j |
                res[i] = matrix[i][-1]
            end
        end
        return res
    end

    def substitute(matrix, res)

        puts "\n\n #{matrix.to_s} \n\n"

        matrix.each_with_index do | sub, i |
            r = res.clone
            r.delete_at i
            r.insert -1, 1.0
            sub.each_with_index do | e, j |
                #puts "E: #{e} J: #{j} Res: #{r[j]} #{e * r[j]}"
                matrix[i][j] = e * r[j]
            end
        end
        return matrix
    end

    def calc(matrix, tolerance)
        p = self.prepare matrix

        guess = self.iterate(p.clone, Array.new(matrix.length, 1))
        puts guess.to_s

        res = self.extract_res(guess)
        new_res = []
        guess.each do |h|
            new_res << h.sum
        end
        puts new_res.to_s

        10.times do | i | 
            self.substitute(guess, res)
            new_res = []
            guess.each do |h|
                new_res.insert h.sum
            end
            res = new_res
            guess = p
            puts "Res: #{new_res.to_s}"
        end

    end

end

j = Jacob.new

m1 = [[3, -1, 1, 1], [3, 6, 2, 0],[3, 3,7, 7]]
m2 = [
    [10, -1, 2, 0, 6], 
    [-1, 11, -1, 3, 25],
    [2, -1, 10, -1, -11],
    [0, 3, -1, 8, 15]
]

puts j.calc(m2, 0.0001).to_s


=begin
            begin
            now = last = self.iterate(p, i)



            last = now
            i += 1
        end while (now - last / now) <= tolerance

        --


        last = []
        prescision = 1.0
        10.times do | i |
 
            prescision += prescision / 10 ** i
        end 
=end