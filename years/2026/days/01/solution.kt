fun main() {
    val ids = generateSequence(::readlnOrNull)
        .filter { it.isNotBlank() }
        .map { it.trim().toLong() }

    val idCounts = ids.groupingBy { it }.eachCount()
    val sortedIds = idCounts.keys.sortedBy { idCounts[it] }

    val (x, y, z) = sortedIds.takeLast(3)
    println(x * y * z)

    val (a, b, c) = sortedIds.take(3)
    println(a * b * c)
}
