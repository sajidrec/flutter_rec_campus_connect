import 'package:flutter/material.dart';
import 'package:flutter_rec_campus_connect/app.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

Future<void> main() async {
  await Supabase.initialize(
    url: 'https://hbgdifeefyxqbhjbvpcq.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImhiZ2RpZmVlZnl4cWJoamJ2cGNxIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTg2NTM1NjcsImV4cCI6MjA3NDIyOTU2N30.sNv8zxLTTV5hS8-7VlXLcHR9SAvNxej3OaeQxors28o',
  );
  runApp(RECCampusConnect());
}
