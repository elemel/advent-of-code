fun main() {
    val lines = generateSequence(::readlnOrNull)
    val ids = lines.map { it.toInt() }
    val idCounts = ids.groupingBy { it }.eachCount()
    val sortedIds = idCounts.keys.sortedBy { idCounts.get(it) }.toList()
    val [x, y, z] = sortedIds.takeLast(3)
    println(x * y * z)

    val [a, b, c] = sortedIds.take(3)
    println(a * b * c)
}
