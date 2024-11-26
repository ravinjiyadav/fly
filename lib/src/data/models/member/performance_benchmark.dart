class PerformanceBenchMark {
  // - # of open tasks less than X
  final int openTask;

// - % of Poorly Closed tasks less than Y%
  final double poorlyClosedTask;

// - Avg age of open tasks less than Z days
  final int avgTaskAge;

  const PerformanceBenchMark({
    this.openTask = 1,
    this.poorlyClosedTask = 5,
    this.avgTaskAge = 2,
  });
}
