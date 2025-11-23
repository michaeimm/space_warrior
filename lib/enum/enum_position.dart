import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

@JsonEnum()
enum EnumPosition {
  pitcher("投手"),
  catcher("捕手"),
  firstBaseMan("一壘手"),
  secondBaseMan("二壘手"),
  thirdBaseMan("三壘手"),
  shortStop("遊撃手"),
  fielder("外野手"),
  unknown("");

  final String displayName;

  const EnumPosition(this.displayName);

  Color get color {
    switch (this) {
      case EnumPosition.pitcher:
        return Color(0xFFE91E63);
      case EnumPosition.catcher:
        return Color(0xFF2196F3);
      case EnumPosition.firstBaseMan:
      case EnumPosition.secondBaseMan:
      case EnumPosition.thirdBaseMan:
      case EnumPosition.shortStop:
        return Color(0xFFFFEB3B);
      case EnumPosition.fielder:
        return Color(0xFF4CAF50);
      case EnumPosition.unknown:
        return Colors.grey;
    }
  }
}
