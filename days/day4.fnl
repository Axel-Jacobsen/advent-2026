; not very nice, fennel was harder to pick up again than i expected

(local letters :roygbv)

(local test-inputs {:rgbrgbrgbr 3
                    :?rv 2
                    :o??v???y 5
                    :??bg?v?? 4
                    :??b????? 1
                    :??? 1})

(local input (with-open [f (or (io.open "inputs/day4.txt")
                               (io.open "../inputs/day4.txt"))]
               (icollect [line (f:lines)] line)))

(fn repeats-match [repeat target]
  (fn repeats-match_i [i]
    (if (> i (length target))
        true
        (let [repeat_i (+ 1 (% (- i 1) (length repeat)))
              repeat_c (string.sub repeat repeat_i repeat_i)
              target_c (string.sub target i i)
              matches (or (= target_c repeat_c) (= target_c :?))]
          (if matches
              (repeats-match_i (+ i 1))
              false))))

  (repeats-match_i 1))

(assert (repeats-match :rgb :rgbrgbrgbr))

(fn make-queue []
  (var head 1)
  (var tail 0)
  (local items [])
  {:push (fn [_ val]
           (set tail (+ tail 1))
           (set (. items tail) val))
   :pop (fn [_]
          (when (<= head tail)
            (let [val (. items head)]
              (set (. items head) nil)
              (set head (+ head 1))
              val)))
   :empty? (fn [_] (> head tail))})

; want breadth first search across strings like :o??v???y
(fn candidates [target]
  (local q (make-queue))
  (q:push (string.sub target 1 1))
  (coroutine.wrap (fn []
                    (while (not (q:empty?))
                      (let [current (q:pop)
                            current_len (length current)
                            next_len (+ 1 current_len)
                            current_letter (string.sub current current_len
                                                       current_len)
                            next_letter (string.sub target next_len next_len)
                            has-next (<= next_len (length target))]
                        (if (= :? current_letter)
                            (each [c (letters:gmatch ".")]
                              (let [new (.. (string.sub current 1 -2) c)]
                                (coroutine.yield new)
                                (when has-next (q:push (.. new next_letter)))))
                            (do
                              (coroutine.yield current)
                              (when has-next
                                (q:push (.. current next_letter))))))))))

(fn min-length-sol-bfs [target]
  (var found nil)
  (var final nil)
  (each [repeat (candidates target) &until found]
    (when (repeats-match repeat target)
      (do
        (set found true)
        (set final repeat))))
  (length final))

(each [input expected (pairs test-inputs)]
  (assert (= (min-length-sol-bfs input) expected)))

(fn day1 [inputs]
  (accumulate [sum 0 _ x (ipairs inputs)]
    (+ sum (min-length-sol-bfs x))))

(print (day1 input))

(local part2-input
       (with-open [f (or (io.open "inputs/day4.txt")
                         (io.open "../inputs/day4.txt"))]
         (table.concat (icollect [line (f:lines)] line))))

; min length better
(fn part2 [input]
  (fn all-valid [i p last]
    (let [c (string.sub input i i)]
      (if (or (= last nil) (= c last) (= c :?))
          (if (> (+ i p) (length input))
              true
              (all-valid (+ i p) p (if (= c :?) last c)))
          false)))

  (fn all-phases-valid [p start]
    (let [start (or start 1)]
      (if (> start p)
          true
          (if (all-valid start p nil)
              (all-phases-valid p (+ start 1))
              false))))

  (fn find-valid-p [p]
    (if (all-phases-valid p)
        p
        (if (> (+ p 1) (length input))
            -1
            (find-valid-p (+ p 1)))))

  (find-valid-p 1))

(print (part2 part2-input))
