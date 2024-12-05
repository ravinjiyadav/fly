import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:taskit/src/data/constants/content_scope.dart';
import 'package:taskit/src/logger/dc_logger.dart';
import 'package:taskit/src/utils/debouncer.dart';

final searchKeywordProvider = NotifierProvider.autoDispose
    .family<SearchKeywordNotifier, String, ContentScope>(
  SearchKeywordNotifier.new,
);

class SearchKeywordNotifier
    extends AutoDisposeFamilyNotifier<String, ContentScope> {
  late final Debouncer _debouncer = Debouncer(300.ms);

  @override
  String build(ContentScope arg) {
    return '';
  }

  void updateKeyword(String keyword) {
    logD('$arg Keyword => $keyword');

    _debouncer.call(() {
      state = keyword;
      logD('New state $state');
    });
  }
}
