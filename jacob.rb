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
        new_matrix = []
        matrix.each_with_index do | sub, i |
            r = res.clone
            r.delete_at i
            r.insert -1, 1.0
            row = sub.map.with_index do | e, j |
                #puts "E: {e} J: #{j} Res: #{r[j]} #{e * r[j]}"
                e * r[j]
            end
            new_matrix << row
        end
        return new_matrix
    end

    def calc(matrix, tolerance)
        p = self.prepare matrix

        guess = self.iterate(p.clone, Array.new(matrix.length, 1))
        puts guess.to_s

        res = self.extract_res(guess)
        old_guess =  Array.new(matrix.length, 1)

        target = 10 ** -3
        i = 0
        self.substitute(guess, res)
        err = 0
        begin
            guess = self.substitute(p, res) 
            
            new_res = []
            guess.each { |h| new_res << h.sum }

            err = (new_res.map(&:abs).sum - res.map(&:abs).sum).abs

            puts "Iteration #{i + 1}: #{new_res.to_s} #{err}"
            res = new_res
            old_guess = guess
            i += 1
        end while err > target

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