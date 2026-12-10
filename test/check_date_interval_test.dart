import 'package:lunar_date_time/lunar_date_time.dart';
import 'package:test/test.dart';

void main() {
  group('SolarEvent checkDate interval with non-midnight start', () {
    SolarEvent dailyEvery(int every, {int hour = 21, int minute = 7}) {
      return SolarEvent(
        date: SolarDateTime(2025, 1, 1, hour, minute),
        title: 'Daily every $every',
        repeat: SolarRepeat.daily().copyWith(every: every),
      );
    }

    test('daily every=2 from 21:07 matches 1,3,5,7 not 2,4,6', () {
      final event = dailyEvery(2);
      expect(event.checkDate(SolarDateTime(2025, 1, 1)), isTrue);
      expect(event.checkDate(SolarDateTime(2025, 1, 3)), isTrue);
      expect(event.checkDate(SolarDateTime(2025, 1, 5)), isTrue);
      expect(event.checkDate(SolarDateTime(2025, 1, 7)), isTrue);
      expect(event.checkDate(SolarDateTime(2025, 1, 2)), isFalse);
      expect(event.checkDate(SolarDateTime(2025, 1, 4)), isFalse);
      expect(event.checkDate(SolarDateTime(2025, 1, 6)), isFalse);
    });

    test('daily every=2 from 00:07 matches 1,3,5,7 not 2,4,6', () {
      final event = dailyEvery(2, hour: 0, minute: 7);
      expect(event.checkDate(SolarDateTime(2025, 1, 1)), isTrue);
      expect(event.checkDate(SolarDateTime(2025, 1, 3)), isTrue);
      expect(event.checkDate(SolarDateTime(2025, 1, 5)), isTrue);
      expect(event.checkDate(SolarDateTime(2025, 1, 7)), isTrue);
      expect(event.checkDate(SolarDateTime(2025, 1, 2)), isFalse);
      expect(event.checkDate(SolarDateTime(2025, 1, 4)), isFalse);
      expect(event.checkDate(SolarDateTime(2025, 1, 6)), isFalse);
    });

    test('daily every=3 from 21:07 matches 1,4,7,10 not 2,5,8', () {
      final event = dailyEvery(3);
      expect(event.checkDate(SolarDateTime(2025, 1, 1)), isTrue);
      expect(event.checkDate(SolarDateTime(2025, 1, 4)), isTrue);
      expect(event.checkDate(SolarDateTime(2025, 1, 7)), isTrue);
      expect(event.checkDate(SolarDateTime(2025, 1, 10)), isTrue);
      expect(event.checkDate(SolarDateTime(2025, 1, 2)), isFalse);
      expect(event.checkDate(SolarDateTime(2025, 1, 5)), isFalse);
      expect(event.checkDate(SolarDateTime(2025, 1, 8)), isFalse);
    });

    test('daily every=3 from 00:07 matches 1,4,7,10 not 2,5,8', () {
      final event = dailyEvery(3, hour: 0, minute: 7);
      expect(event.checkDate(SolarDateTime(2025, 1, 1)), isTrue);
      expect(event.checkDate(SolarDateTime(2025, 1, 4)), isTrue);
      expect(event.checkDate(SolarDateTime(2025, 1, 7)), isTrue);
      expect(event.checkDate(SolarDateTime(2025, 1, 10)), isTrue);
      expect(event.checkDate(SolarDateTime(2025, 1, 2)), isFalse);
      expect(event.checkDate(SolarDateTime(2025, 1, 5)), isFalse);
      expect(event.checkDate(SolarDateTime(2025, 1, 8)), isFalse);
    });

    test(
        'weekly every=2 from Monday 2025-01-06 21:07 matches Jan 6 and Jan 20, not Jan 13 or Jan 27',
        () {
      final event = SolarEvent(
        date: SolarDateTime(2025, 1, 6, 21, 7),
        title: 'Biweekly',
        repeat: SolarRepeat.weekly().copyWith(every: 2),
      );
      expect(event.checkDate(SolarDateTime(2025, 1, 6)), isTrue);
      expect(event.checkDate(SolarDateTime(2025, 1, 20)), isTrue);
      expect(event.checkDate(SolarDateTime(2025, 1, 13)), isFalse);
      expect(event.checkDate(SolarDateTime(2025, 1, 27)), isFalse);
      // Non-matching weekday never matches.
      expect(event.checkDate(SolarDateTime(2025, 1, 7)), isFalse);
      expect(event.checkDate(SolarDateTime(2025, 1, 21)), isFalse);
    });

    test('weekly every=2 from 00:07 on Monday 2025-01-06', () {
      final event = SolarEvent(
        date: SolarDateTime(2025, 1, 6, 0, 7),
        title: 'Biweekly 00:07',
        repeat: SolarRepeat.weekly().copyWith(every: 2),
      );
      expect(event.checkDate(SolarDateTime(2025, 1, 6)), isTrue);
      expect(event.checkDate(SolarDateTime(2025, 1, 20)), isTrue);
      expect(event.checkDate(SolarDateTime(2025, 1, 13)), isFalse);
      expect(event.checkDate(SolarDateTime(2025, 1, 27)), isFalse);
    });

    test('midnight-based daily every=2 still matches 1,3,5 not 2,4', () {
      final event = SolarEvent(
        date: SolarDateTime(2025, 1, 1),
        title: 'Daily midnight',
        repeat: SolarRepeat.daily().copyWith(every: 2),
      );
      expect(event.checkDate(SolarDateTime(2025, 1, 1)), isTrue);
      expect(event.checkDate(SolarDateTime(2025, 1, 3)), isTrue);
      expect(event.checkDate(SolarDateTime(2025, 1, 5)), isTrue);
      expect(event.checkDate(SolarDateTime(2025, 1, 2)), isFalse);
      expect(event.checkDate(SolarDateTime(2025, 1, 4)), isFalse);
    });

    test('midnight-based weekly every=2 still matches Jan 6, Jan 20 not Jan 13',
        () {
      final event = SolarEvent(
        date: SolarDateTime(2025, 1, 6),
        title: 'Biweekly midnight',
        repeat: SolarRepeat.weekly().copyWith(every: 2),
      );
      expect(event.checkDate(SolarDateTime(2025, 1, 6)), isTrue);
      expect(event.checkDate(SolarDateTime(2025, 1, 20)), isTrue);
      expect(event.checkDate(SolarDateTime(2025, 1, 13)), isFalse);
    });

    test('weekly every=1 from 21:07 matches every same weekday', () {
      final event = SolarEvent(
        date: SolarDateTime(2025, 1, 6, 21, 7),
        title: 'Weekly',
        repeat: SolarRepeat.weekly(),
      );
      expect(event.checkDate(SolarDateTime(2025, 1, 6)), isTrue);
      expect(event.checkDate(SolarDateTime(2025, 1, 13)), isTrue);
      expect(event.checkDate(SolarDateTime(2025, 1, 20)), isTrue);
      expect(event.checkDate(SolarDateTime(2025, 1, 14)), isFalse);
    });

    test('dates before the start never match (negative diff)', () {
      final daily = SolarEvent(
        date: SolarDateTime(2025, 1, 3, 21, 7),
        title: 'Daily every 2',
        repeat: SolarRepeat.daily().copyWith(every: 2),
      );
      expect(daily.checkDate(SolarDateTime(2025, 1, 1)), isFalse);
      expect(daily.checkDate(SolarDateTime(2024, 12, 31)), isFalse);

      final weekly = SolarEvent(
        date: SolarDateTime(2025, 1, 6, 21, 7),
        title: 'Weekly every 2',
        repeat: SolarRepeat.weekly().copyWith(every: 2),
      );
      expect(weekly.checkDate(SolarDateTime(2024, 12, 30)), isFalse);
      expect(weekly.checkDate(SolarDateTime(2024, 12, 23)), isFalse);
    });

    test('repeat.toDate end boundary is respected', () {
      final event = SolarEvent(
        date: SolarDateTime(2025, 1, 1, 21, 7),
        title: 'Daily every 2 bounded',
        repeat: SolarRepeat(
          fromDate: SolarDateTime(2025, 1, 1).dateOnly(),
          toDate: SolarDateTime(2025, 1, 7),
          frequency: RepeatFrequency.daily,
          every: 2,
        ),
      );
      expect(event.checkDate(SolarDateTime(2025, 1, 1)), isTrue);
      expect(event.checkDate(SolarDateTime(2025, 1, 5)), isTrue);
      expect(event.checkDate(SolarDateTime(2025, 1, 7)), isTrue);
      expect(event.checkDate(SolarDateTime(2025, 1, 2)), isFalse);
      // Jan 9 would be on-interval but is past toDate.
      expect(event.checkDate(SolarDateTime(2025, 1, 9)), isFalse);
    });

    test('repeat.no still only matches the start day', () {
      final event = SolarEvent(
        date: SolarDateTime(2025, 1, 1, 21, 7),
        title: 'No repeat',
        repeat: SolarRepeat.no(),
      );
      expect(event.checkDate(SolarDateTime(2025, 1, 1)), isTrue);
      expect(event.checkDate(SolarDateTime(2025, 1, 2)), isFalse);
    });
  });

  group('LunarEvent checkDate interval with non-midnight start', () {
    test('daily every=2 from 21:07 matches lunar days 1,3,5,7 not 2,4,6', () {
      final event = LunarEvent(
        date: LunarDateTime(2025, 1, 1, 21, 7),
        title: 'Lunar daily every 2',
        repeat: LunarRepeat.daily().copyWith(every: 2),
      );
      expect(event.checkDate(LunarDateTime(2025, 1, 1)), isTrue);
      expect(event.checkDate(LunarDateTime(2025, 1, 3)), isTrue);
      expect(event.checkDate(LunarDateTime(2025, 1, 5)), isTrue);
      expect(event.checkDate(LunarDateTime(2025, 1, 7)), isTrue);
      expect(event.checkDate(LunarDateTime(2025, 1, 2)), isFalse);
      expect(event.checkDate(LunarDateTime(2025, 1, 4)), isFalse);
      expect(event.checkDate(LunarDateTime(2025, 1, 6)), isFalse);
    });

    test('daily every=3 from 00:07 matches lunar days 1,4,7,10 not 2,5,8',
        () {
      final event = LunarEvent(
        date: LunarDateTime(2025, 1, 1, 0, 7),
        title: 'Lunar daily every 3',
        repeat: LunarRepeat.daily().copyWith(every: 3),
      );
      expect(event.checkDate(LunarDateTime(2025, 1, 1)), isTrue);
      expect(event.checkDate(LunarDateTime(2025, 1, 4)), isTrue);
      expect(event.checkDate(LunarDateTime(2025, 1, 7)), isTrue);
      expect(event.checkDate(LunarDateTime(2025, 1, 10)), isTrue);
      expect(event.checkDate(LunarDateTime(2025, 1, 2)), isFalse);
      expect(event.checkDate(LunarDateTime(2025, 1, 5)), isFalse);
      expect(event.checkDate(LunarDateTime(2025, 1, 8)), isFalse);
    });

    test('weekly every=2 from 21:07 matches +0 and +14 days, not +7', () {
      final event = LunarEvent(
        date: LunarDateTime(2025, 1, 1, 21, 7),
        title: 'Lunar weekly every 2',
        repeat: LunarRepeat.weekly().copyWith(every: 2),
      );
      expect(event.checkDate(LunarDateTime(2025, 1, 1)), isTrue);
      expect(event.checkDate(LunarDateTime(2025, 1, 15)), isTrue);
      expect(event.checkDate(LunarDateTime(2025, 1, 8)), isFalse);
      expect(event.checkDate(LunarDateTime(2025, 1, 22)), isFalse);
    });

    test('dates before the lunar start never match', () {
      final event = LunarEvent(
        date: LunarDateTime(2025, 1, 3, 21, 7),
        title: 'Lunar daily every 2',
        repeat: LunarRepeat.daily().copyWith(every: 2),
      );
      expect(event.checkDate(LunarDateTime(2025, 1, 1)), isFalse);
    });
  });
}
