module MergeSort
  def self.sort(array, result = [])
    # if array is of length start merging the array
    return array if array.length <= 1

    # split the array into chunks
    split_point = (array.length / 2).floor
    arr1 = sort(array[0, split_point])
    arr2 = sort(array[split_point..])

    # merge chunks
    until arr1.empty? || arr2.empty?
      min_value = arr1[0] <= arr2[0] ? arr1.shift : arr2.shift
      result << min_value
    end

    result += arr1.empty? ? arr2 : arr1
    result
  end
end

p MergeSort.sort([])
p MergeSort.sort([73])
p MergeSort.sort([1, 2, 3, 4, 5])
p MergeSort.sort([3, 2, 1, 13, 8, 5, 0, 1])
p MergeSort.sort([105, 79, 100, 110])
p MergeSort.sort([4, 531, 23, 53, 33, 66, 12, 354, 657])

