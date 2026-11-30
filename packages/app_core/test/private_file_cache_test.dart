import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:app_core/app_core.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('PrivateFileCache', () {
    late int downloads;
    late DateTime now;
    late Directory temp;
    late PrivateFileCache cache;

    setUp(() async {
      downloads = 0;
      now = DateTime(2026);
      temp = await Directory.systemTemp.createTemp('pfc_test');
      cache = PrivateFileCache(
        maxBytes: 10,
        maxAge: const Duration(hours: 24),
        clock: () => now,
        tempRoot: temp,
        download: (uri) async {
          downloads++;
          final size = int.parse(uri.pathSegments.last);
          return Uint8List(size);
        },
      );
    });

    tearDown(() async {
      if (temp.existsSync()) await temp.delete(recursive: true);
    });

    Uri u(int size, [String name = 'f']) =>
        Uri.parse('https://api.test/$name/$size');

    test('second open is served from RAM', () async {
      await cache.bytes(u(4));
      await cache.bytes(u(4));
      expect(downloads, 1);
      expect(cache.sizeInBytes, 4);
    });

    test('least recently used files are dropped beyond maxBytes', () async {
      await cache.bytes(u(4, 'a'));
      await cache.bytes(u(4, 'b'));
      await cache.bytes(u(4, 'a')); // a is now most recent
      await cache.bytes(u(4, 'c')); // evicts b
      expect(cache.sizeInBytes, 8);
      await cache.bytes(u(4, 'a'));
      expect(downloads, 3);
      await cache.bytes(u(4, 'b'));
      expect(downloads, 4);
    });

    test(
      'too-big files are served but not kept; old files re-download',
      () async {
        await cache.bytes(u(50));
        expect(cache.sizeInBytes, 0);
        await cache.bytes(u(2));
        now = now.add(const Duration(hours: 25));
        await cache.bytes(u(2));
        expect(downloads, 3);
      },
    );

    test(
      'concurrent opens share one download; key overrides the URL',
      () async {
        await Future.wait([cache.bytes(u(3)), cache.bytes(u(3))]);
        expect(downloads, 1);
        await cache.bytes(u(3, 'signed-1'), key: 'file-9');
        await cache.bytes(u(3, 'signed-2'), key: 'file-9');
        expect(downloads, 2);
      },
    );

    test(
      'temp file exists only while used; clear wipes RAM and disk',
      () async {
        late String path;
        await cache.withTempFile(u(5), extension: '.pdf', (p) async {
          path = p;
          expect(File(p).lengthSync(), 5);
          expect(p, endsWith('.pdf'));
        });
        expect(File(path).existsSync(), isFalse);

        await cache.clear();
        expect(cache.sizeInBytes, 0);
        expect(Directory('${temp.path}/private_files').existsSync(), isFalse);
      },
    );

    test('a download finishing after clear() is not kept', () async {
      final gate = Completer<Uint8List>();
      final slow = PrivateFileCache(download: (_) => gate.future);
      final first = slow.bytes(u(4));
      await slow.clear(); // sign-out while downloading
      gate.complete(Uint8List(4));
      expect((await first).length, 4);
      expect(slow.sizeInBytes, 0);
    });
  });
}
