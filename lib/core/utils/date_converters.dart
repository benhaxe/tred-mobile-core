String dateToIso8601(DateTime date) => date.toIso8601String();

String dateToUtcIso8601(DateTime date) => date.toUtc().toIso8601String();

String? nullableDateToUtcIso8601(DateTime? date) =>
    date?.toUtc().toIso8601String();
