

import 'dart:ui';

import 'package:insurance_app/Domain/ChartData/chart_data.dart';
import 'package:insurance_app/Domain/WatchList/watchlist.dart';

var data = [10,6.0, 8.0, -5, 11, 5, -2, 7, -3, 6, 8, 10];
class Utils{



  static List<WatchList> watchListData = [
    WatchList('assets/icons/dropbox.svg', 'Dropbox, Inc', '5.288', 'DB', '+0.89%'),
    WatchList('assets/icons/google.svg', 'Google, Inc', '6.457', 'GOGL', '+0.89%'),
    WatchList('assets/icons/twitter.svg', 'Twitter, Inc', '6.457', 'TWTR', '+0.89%'),
  ];

  static List<WatchList> watchListDataFolder = [
    WatchList('assets/icons/dropbox.svg', 'Dropbox, Inc', '5.288', 'DB', '+0.89%'),
    WatchList('assets/icons/google.svg', 'Google, Inc', '6.457', 'GOGL', '+0.89%'),
    WatchList('assets/icons/twitter.svg', 'Twitter, Inc', '6.457', 'TWTR', '+0.89%'),
    WatchList('assets/icons/facebook.svg', 'Facebook, Inc', '6.457', 'FB', '+0.89%'),
    WatchList('assets/icons/nike.svg', 'Nike, Inc', '6.457', 'NKE', '+0.89%'),
    WatchList('assets/icons/spotify.svg', 'Spotify, Inc', '6.457', 'SPTFY', '+0.89%'),
    WatchList('assets/icons/microsoft.svg', 'Microsoft, Inc', '6.457', 'MSFT', '+0.89%'),
  ];

  static List<ChartData> chartDataHere = [
    ChartData(2010, 35),
    ChartData(2011, 28),
    ChartData(2012, 34),
    ChartData(2013, 32),
    ChartData(2014, 40)
  ];

}
