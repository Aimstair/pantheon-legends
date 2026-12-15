// VM side of the web determinism test: sends the raw data files to the
// browser, then the VM's own results for the same seeds.
import 'dart:io';

import 'package:pl_content/pl_content.dart';
import 'package:stream_channel/stream_channel.dart';

import '../support.dart';
import 'runs.dart';

Future<void> hybridMain(StreamChannel<Object?> channel, Object? message) async {
  final dir = dataDir();
  final files = <String, String>{
    for (final f in contentFiles) f: File('$dir/$f.json').readAsStringSync(),
  };
  channel.sink.add(files);
  final c = await content();
  channel.sink.add(runAllSeeds(c));
  await channel.sink.close();
}
