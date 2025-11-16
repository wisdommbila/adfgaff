import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

Widget myText(String word, Color color, double fontsize, FontWeight fontWeight,
        TextAlign textAlign) =>
    Text(
      word,
      overflow: TextOverflow.ellipsis,
      maxLines: 3,
      style: GoogleFonts.roboto(
          color: color, fontWeight: fontWeight, fontSize: fontsize),
    );
