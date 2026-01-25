import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_numkit/flutter_numkit.dart';

class CourseRecordedVideoWatermarkCubit extends Cubit<Alignment> {
  CourseRecordedVideoWatermarkCubit() : super(Alignment.bottomLeft) {
    _startTimer();
  }

  Timer? _timer;

  void _startTimer() {
    List<Alignment> alignments = [Alignment.topLeft, Alignment.bottomRight, Alignment.topRight, Alignment.bottomLeft];

    int index = 0;

    _timer = Timer.periodic(15.sec, (_) {
      emit(alignments[index]);
      index = (index + 1) % alignments.length;
    });
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
