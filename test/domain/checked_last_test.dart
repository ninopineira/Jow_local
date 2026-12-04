import 'package:flutter_test/flutter_test.dart';
import 'package:popote/domain/shopping.dart';

void main() {
  test('un élément coché passe en bas, les autres gardent leur ordre', () {
    final checked = {'b'};
    expect(checkedLast(['a', 'b', 'c', 'd'], checked.contains), [
      'a',
      'c',
      'd',
      'b',
    ]);
  });

  test('décocher remet l’élément à sa place d’origine', () {
    final items = ['a', 'b', 'c', 'd'];
    expect(checkedLast(items, {'b', 'd'}.contains), ['a', 'c', 'b', 'd']);
    expect(checkedLast(items, {'d'}.contains), ['a', 'b', 'c', 'd']);
    expect(checkedLast(items, (_) => false), items);
  });
}
