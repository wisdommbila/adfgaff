import 'dart:async';
import 'dart:developer';
import 'dart:io';
import 'dart:math' as Random;

import 'package:audio_session/audio_session.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:just_audio/just_audio.dart';
import 'package:twogeda/models/artist_model.dart';
import 'package:twogeda/screens/stereo/artists/upload/upload_home.dart';
import 'package:twogeda/widgets/bottom_sheet/music-player-bottom.dart';

import '../APIServices/stereo/stereo_api_services.dart';
import '../widgets/bottom_sheet/upload_note.dart';

class StereoStateController extends GetxController {
  // INSTANT VARIABLES
  bool _isLoading = false;
  bool _isItemLoading = false;
  bool _isPlayLoading = false;
  String _albumName = "";
  String _albumDescription = "";
  List<dynamic> _songList = [];
  List<dynamic> _albums = [];
  List<dynamic> _recentAlbums = [];
  List<dynamic> _topAlbums = [];
  List<dynamic> _trendingSongs = [];
  List<dynamic> _artists = [];
  final bool _isStickArtist = false;
  final bool _isAnArtist = false;
  bool _isListener = false;
  String _artistName = "";
  String _artisDescription = "";
  Artist _artist = Artist();
  final List<String> _uploadTypes = [
    "Single",
    "Album/EP",
  ];
  String _selectedType = "";
  File? _audioFile;
  File? _coverImage;
  final ImagePicker _imagePicker = ImagePicker();
  String _songTitle = "";
  String _selectedCategoryId = "";
  List _categories = [];
  List _recentUploads = [];
  final List _albumSongs = [];
  List _stickArtists = [];
  List _libraryList = [];
  List _uploadedAlbumSongs = [];
  final int _currentSongIndex = 0;
  Map<String, dynamic>? _selectedSong;
  List<dynamic> _filteredList = [];
  List<dynamic> _filteredArtistList = [];
  List<dynamic> _filteredSongList = [];
  List<dynamic> _downloadedSongs = [];
  List<dynamic> _recentlyPlayedSongs = [];
  List<dynamic> _playlist = [];

  // GETTERS
  bool get isLoading => _isLoading;
  bool get isItemLoading => _isItemLoading;
  bool get isPlayLoading => _isPlayLoading;
  bool get isAnArtist => _isAnArtist;
  String get albumName => _albumName;
  String get albumDescription => _albumDescription;
  List get songList => _songList;
  List get albums => _albums;
  List get uploadedAlbumSongs => _uploadedAlbumSongs;
  List get recentAlbums => _recentAlbums;
  List get topAlbums => _topAlbums;
  List get trendingSongs => _trendingSongs;
  List get artists => _artists;
  bool get isStickArtist => _isStickArtist;
  bool get isListener => _isListener;
  String get artistName => _artistName;
  String get artistDescription => _artisDescription;
  Artist get artist => _artist;
  List get uploadTypes => _uploadTypes;
  String get selectedType => _selectedType;
  File? get audioFile => _audioFile;
  File? get coverImage => _coverImage;
  String get songTitle => _songTitle;
  String get selectedCategoryId => _selectedCategoryId;
  List get categories => _categories;
  List get recentUploads => _recentUploads;
  List get albumSongs => _albumSongs;
  List get stickArtists => _stickArtists;
  List get libraryList => _libraryList;
  AudioPlayer get audioPlayer => _audioPlayer;
  int get currentSongIndex => _currentSongIndex;
  Map? get selectedSong => _selectedSong;
  List get filteredList => _filteredList;
  List get filteredArtistList => _filteredArtistList;
  List get filteredSongList => _filteredSongList;
  List get downloadedSongs => _downloadedSongs;
  List get recentlyPlayedSongs => _recentlyPlayedSongs;
  List get playlist => _playlist;

  // ========== PLAYER FUNCTIONALITY ===========

  final _audioPlayer = AudioPlayer();
  int _playIndex = 0;
  bool _isPlaying = false;
  final Rx<Duration> _duration = const Duration().obs;
  final Rx<Duration> _position = const Duration().obs;
  final Rx<Duration> _bufferedPosition = const Duration().obs;
  bool _isShuffling = false;
  List<AudioSource> _audioSources = [];

  int get playIndex => _playIndex;
  bool get isPlaying => _isPlaying;
  Rx<Duration> get duration => _duration;
  Rx<Duration> get position => _position;
  Rx<Duration> get bufferedPosition => _bufferedPosition;
  bool get isShuffiling => _isShuffling;

  updateIsPlaying(value) {
    _isPlaying = value;
    update();
  }

  void shuffle(List songs) {
    final shuffledList = List<AudioSource>.from(_audioSources)
      ..shuffle(Random.Random());
    _audioPlayer
        .setAudioSource(ConcatenatingAudioSource(children: shuffledList));
  }

  updateAudioSourceList(List urls) {
    _audioSources =
        urls.map((e) => AudioSource.uri(Uri.parse(e["audio_file"]))).toList();
    log(_audioSources.toString());
    update();
  }

  toggleShuffle(List songs) {
    _isShuffling = !_isShuffling;
    if (_isShuffling) {
      shuffle(songs);
    } else {
      _audioPlayer
          .setAudioSource(ConcatenatingAudioSource(children: _audioSources));
    }
    update();
  }

  updateSlider(value) {
    _audioPlayer.seek(Duration(milliseconds: value.round()));
    update();
  }

  String formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(60);
    final seconds = duration.inSeconds.remainder(60);
    return [if (hours > 0) hours, minutes, seconds].map(twoDigits).join(':');
  }

  playSong(url, index) async {
    _playIndex = index;

    final session = await AudioSession.instance;
    await session.configure(const AudioSessionConfiguration.music());
    await _audioPlayer
        .setAudioSource(ConcatenatingAudioSource(children: _audioSources));

    try {
      await _audioPlayer.setAudioSource(
        AudioSource.uri(Uri.parse(url)),
      );
      _audioPlayer.durationStream.listen((d) {
        _duration.value = d ?? Duration.zero;
      });
      _audioPlayer.positionStream.listen((p) {
        _position.value = p;
      });
      _audioPlayer.bufferedPositionStream.listen((bp) {
        _bufferedPosition.value = bp;
      });

      _audioPlayer.play();

      updateIsPlaying(true);
    } on Exception catch (e) {
      log(e.toString());
    }

    update();
  }

  pauseSong() async {
    try {
      await _audioPlayer.pause();
      updateIsPlaying(false);
    } on Exception catch (e) {
      log(e.toString());
    }

    update();
  }

  stopSong() async {
    try {
      await _audioPlayer.stop();
      updateIsPlaying(false);
    } on Exception catch (e) {
      log(e.toString());
    }

    update();
  }

  // SETTERS
  updateIsLoading(value) {
    _isLoading = value;
    update();
  }

  updatePlaylist(value) {
    _playlist = value;
    update();
  }

  updateItemLoading(value) {
    _isItemLoading = value;
    update();
  }

  updatePlayLoading(value) {
    _isPlayLoading = value;
    update();
  }

  updateAlbumName(value) {
    _albumName = value;
    update();
  }

  updateAlbumDescription(value) {
    _albumDescription = value;
    update();
  }

  updateAlbumList(value) {
    _albums = value;
    update();
  }

  updatelibraryList(value) {
    _libraryList = value;
    update();
  }

  updateRecentAlbums(value) {
    _recentAlbums = value;
    update();
  }

  updateSelectedSong(value) {
    _selectedSong = value;
    update();
  }

  updateTopAlbums(value) {
    _topAlbums = value;
    update();
  }

  updateArtists(value) {
    _artists = value;
    update();
  }

  updateAlbumSongs(value) {
    _albumSongs.add(value);
    update();
  }

  updateArtistName(value) {
    _artistName = value;
    update();
  }

  addToAlbumSongs(value) {
    _uploadedAlbumSongs = value;
    update();
  }

  updateArtistDescription(value) {
    _artisDescription = value;
    update();
  }

  updateIsListener(value) {
    _isListener = value;
    update();
  }

  toggleStickArtist(value) {
    _stickArtists[value] = !_stickArtists[value];
    (_stickArtists[value])
        ? stickArtist(_artists[value]["id"])
        : unstickArtist(_artists[value]["id"]);
    update();
  }

  updateSongList(value) {
    _songList = value;
    update();
  }

  updateSelectedUploadType(value) {
    _selectedType = value;
    update();
  }

  updateCoverImage(value) {
    _coverImage = value;
    update();
  }

  updateAudioFile(value) {
    _audioFile = value;
    update();
  }

  updateSongTitle(value) {
    _songTitle = value;
    update();
  }

  updateSelectedCategoryId(value) {
    _selectedCategoryId = value.toString();
    update();
  }

  updateCategories(value) {
    _categories = value;
    update();
  }

  updateRecentUploads(value) {
    _recentUploads = value;
    update();
  }

  updateStickArtist() {
    _stickArtists = List.filled(_artists.length, false);
    update();
  }

  updateTrendingSongs(value) {
    _trendingSongs = value;
    update();
  }

  updateFilteredList() {
    _filteredList = _songList + _artists;
    update();
  }

  updateFilteredSongList() {
    _filteredSongList = _songList;
    update();
  }

  updateFilteredArtistList() {
    _filteredArtistList = _artists;
    update();
  }

  filterList(String query) {
    _filteredList = (_songList + _artists)
        .where((result) =>
            result["name"].toLowerCase().contains(query.toLowerCase()))
        .toList();

    update();
  }

  filterSongList(String query) {
    _filteredSongList = _songList
        .where((result) =>
            result["title"].toLowerCase().contains(query.toLowerCase()))
        .toList();

    update();
  }

  filterArtistList(String query) {
    _filteredArtistList = _artists
        .where((result) =>
            result["artist_name"].toLowerCase().contains(query.toLowerCase()))
        .toList();

    update();
  }

  // ========== INPUT OUTPUT =========

  Future<void> getAudioFile() async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles();

      if (result != null) {
        File file = File(result.files.single.path!);
        log(file.path);
        updateAudioFile(file);
      } else {
        Get.snackbar("Alert", "Select file to continue",
            colorText: Colors.white, backgroundColor: Colors.red);
      }
    } catch (e) {
      log(e.toString());
    }
    update();
  }

  Future<void> getAlbumAudio() async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles();

      if (result != null) {
        File file = File(result.files.single.path!);
        log(file.path);
        uploadSongInAlbum(file);
      } else {
        Get.snackbar("Alert", "Select file to continue",
            colorText: Colors.white, backgroundColor: Colors.red);
      }
    } catch (e) {
      log(e.toString());
    }
    update();
  }

  Future<void> getAlbumAudioFile() async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles();

      if (result != null) {
        File file = File(result.files.single.path!);
        log(file.path);
        updateAudioFile(file);
      } else {
        Get.snackbar("Success", "Select file to continue",
            backgroundColor: Colors.red);
      }
    } catch (e) {
      log(e.toString());
    }
    update();
  }

  // IMAGE PICKER
  Future<void> getCoverImage(ImageSource imageSource) async {
    try {
      var pickedImage = await _imagePicker.pickImage(
        source: imageSource,
      );
      if (pickedImage != null) {
        _coverImage = File(pickedImage.path);
      } else {
        Get.snackbar("Failed", "No image selected!",
            colorText: Colors.white, backgroundColor: Colors.red);
      }
    } on PlatformException catch (e) {
      print(e);
    }

    update();
  }

  // UPLOAD ALBUM
  Future uploadAlbum(context) async {
    updateIsLoading(true);

    var data = {
      "name": _albumName,
      "about": _albumDescription,
      "cover_image": _coverImage!.path
    };

    var response = await StereoApiServices().addAlbumService(data);
    var responseData = response!.data;
    log(responseData.toString());

    if (response.statusCode == 200 || response.statusCode == 201) {
      updateIsLoading(false);

      UploadNote().show(context, responseData["data"]["id"]);
    } else {
      updateIsLoading(false);
    }
  }

  // ADD ALBUM
  Future addToAlbum(context, id) async {
    updateIsLoading(true);

    var data = {
      "category_id": _selectedCategoryId,
      "title": _albumName,
      "cover_image": _coverImage!.path,
      "audio_file": _audioFile!.path,
    };

    var response = await StereoApiServices().uploadSongToAlbum(data, id);
    var responseData = response!.data;
    log(responseData.toString());

    if (response.statusCode == 200 || response.statusCode == 201) {
      updateIsLoading(false);
    } else {
      updateIsLoading(false);
    }
  }

  // GET ALBUMS
  Future getAlbums() async {
    updateIsLoading(true);

    var response = await StereoApiServices().getAlbumService();
    var responseData = response!.data;
    log(responseData.toString());

    if (response.statusCode == 200 || response.statusCode == 201) {
      updateIsLoading(false);

      updateAlbumList(responseData["data"]);
    } else {
      updateIsLoading(false);
    }
  }

  // GET CATEGOREIS
  Future getCategories() async {
    updateIsLoading(true);

    var response = await StereoApiServices().getCategoriesService();
    var responseData = response!.data;
    log(responseData.toString());

    if (response.statusCode == 200 || response.statusCode == 201) {
      updateIsLoading(false);

      updateCategories(responseData["data"]);
    } else {
      updateIsLoading(false);
    }
  }

  // GET RECENT ALBUMS
  Future getRecentAlbums() async {
    updateIsLoading(true);

    var response = await StereoApiServices().getRecentAlbumService();
    var responseData = response!.data;
    log(responseData.toString());

    if (response.statusCode == 200 || response.statusCode == 201) {
      updateIsLoading(false);

      updateRecentAlbums(responseData["data"]);
    } else {
      updateIsLoading(false);
    }
  }

  // GET RECENT UPLOADS
  Future getRecentUploads() async {
    updateIsLoading(true);

    var response = await StereoApiServices().getRecentUploadService();
    var responseData = response!.data;
    log(responseData.toString());

    if (response.statusCode == 200 || response.statusCode == 201) {
      updateIsLoading(false);

      updateRecentUploads(responseData["data"]);
    } else {
      updateIsLoading(false);
    }
  }

  // GET TOP ALBUMS
  Future getTopAlbums() async {
    updateIsLoading(true);

    var response = await StereoApiServices().getTopAlbumsService();
    var responseData = response!.data;
    log(responseData.toString());

    if (response.statusCode == 200 || response.statusCode == 201) {
      updateIsLoading(false);

      updateTopAlbums(responseData["data"]);
    } else {
      updateIsLoading(false);
    }
  }

  // GET TOP ALBUMS
  Future getTrendingSongs() async {
    updateIsLoading(true);

    var response = await StereoApiServices().getTrendingSongService();
    var responseData = response!.data;
    log(responseData.toString());

    if (response.statusCode == 200 || response.statusCode == 201) {
      updateIsLoading(false);

      updateTrendingSongs(responseData["data"]);
    } else {
      updateIsLoading(false);
    }

    update();
  }

  // GET ALL ARTISTS
  Future getAllArtists() async {
    updateIsLoading(true);

    var response = await StereoApiServices().getArtistServices();
    var responseData = response!.data;
    log(responseData.toString());

    if (response.statusCode == 200 || response.statusCode == 201) {
      updateIsLoading(false);

      updateArtists(responseData["data"]);
      updateFilteredArtistList();

      updateStickArtist();
    } else {
      updateIsLoading(false);
    }
  }

  // GET ALL ARTISTS
  Future getArtistProfile() async {
    updateIsLoading(true);

    var response = await StereoApiServices().getArtistProfileService();
    var responseData = response!.data;
    log(responseData.toString());

    if (response.statusCode == 200 || response.statusCode == 201) {
      updateIsLoading(false);

      _artist = Artist.fromMap(responseData["data"]);
      // (responseData["data"]["id"] != null)?
      // Get.off(()=> UploadHome()):
      // null;
    } else {
      updateIsLoading(false);
    }

    update();
  }

  // REGISTER PROFILE
  Future registerArtist() async {
    updateIsLoading(true);

    var response = await StereoApiServices()
        .registeArtistRoute(_artistName, "", _artisDescription);
    var responseData = response!.data;
    log(responseData.toString());

    if (response.statusCode == 200 || response.statusCode == 201) {
      updateIsLoading(false);

      Get.to(() => UploadHome());

      Get.snackbar(
        "Success",
        "Artist created successfully",
        backgroundColor: Colors.green,
      );
    } else {
      updateIsLoading(false);
    }
  }

  // STICK ARTISTS
  Future stickArtist(id) async {
    var response = await StereoApiServices().stickArtistService(id);
    var responseData = response!.data;
    log(responseData.toString());

    if (response.statusCode == 200 || response.statusCode == 201) {
      Get.snackbar(
        "Success",
        responseData["message"],
        colorText: Colors.white,
        backgroundColor: Colors.green,
      );
    } else {
      Get.snackbar(
        "Failed",
        responseData["message"],
        colorText: Colors.white,
        backgroundColor: Colors.red,
      );
    }

    update();
  }

  // UNSTICK ARTISTS
  Future unstickArtist(id) async {
    var response = await StereoApiServices().unStickService(id);
    var responseData = response!.data;
    log(responseData.toString());

    if (response.statusCode == 200 || response.statusCode == 201) {
    } else {}

    update();
  }

  // UPLOAD SONG
  Future uploadSong() async {
    updateIsLoading(true);

    var response = await StereoApiServices().addSongService(
        _selectedCategoryId, coverImage!.path, audioFile!.path, _songTitle);
    var responseData = response!.data;
    log(responseData.toString());

    if (response.statusCode == 200 || response.statusCode == 201) {
      updateIsLoading(false);

      Get.offAll(() => UploadHome());

      Get.snackbar("Success", "Song created successfully",
          backgroundColor: Colors.green, colorText: Colors.white);
    } else {
      updateIsLoading(false);

      Get.snackbar("Failed", responseData["message"],
          backgroundColor: Colors.red);
    }

    update();
  }

  // UPLOAD SONG IN ALBUM
  Future uploadSongInAlbum(id) async {
    updateIsLoading(true);

    var data = {
      "category_id": _selectedCategoryId,
      "title": _songTitle,
      "cover_image": _coverImage!.path,
      "audio_file": _audioFile!.path
    };

    log(data.toString());

    var response = await StereoApiServices().uploadSongToAlbum(data, id);
    var responseData = response!.data;
    log(responseData.toString());

    if (response.statusCode == 200 || response.statusCode == 201) {
      updateIsLoading(false);

      Get.snackbar("Success", "Song added successfully",
          backgroundColor: Colors.green, colorText: Colors.white);
    } else {
      updateIsLoading(false);

      Get.snackbar("Failed", responseData["message"],
          backgroundColor: Colors.red);
    }

    update();
  }

  // UPLOAD SONG IN ALBUM
  Future uploadExistingSongInAlbum(songId, albumId) async {
    updateIsLoading(true);

    log(songId.toString());
    log(albumId.toString());

    var response =
        await StereoApiServices().addExistingSongService(songId, albumId);
    var responseData = response!.data;
    log(responseData.toString());

    if (response.statusCode == 200 || response.statusCode == 201) {
      updateIsLoading(false);

      Get.snackbar("Success", "Song added successfully",
          backgroundColor: Colors.green, colorText: Colors.white);
    } else {
      updateIsLoading(false);

      Get.snackbar("Failed", responseData["message"],
          backgroundColor: Colors.red);
    }

    update();
  }

  // GET ALL SONG
  Future getAllSongs() async {
    updateIsLoading(true);

    var response = await StereoApiServices().getAllSongsService();
    var responseData = response!.data;
    log(responseData.toString());

    if (response.statusCode == 200 || response.statusCode == 201) {
      updateIsLoading(false);

      updateSongList(responseData["data"]);
    } else {
      updateIsLoading(false);

      Get.snackbar("Failed", responseData["message"],
          backgroundColor: Colors.red);
    }

    update();
  }

  // DELETE SONG
  Future deleteSong(id) async {
    updateIsLoading(true);

    var response = await StereoApiServices().deleteSongService(id);
    var responseData = response!.data;
    log(responseData.toString());

    if (response.statusCode == 200 || response.statusCode == 204) {
      updateIsLoading(false);

      Get.offAll(() => UploadHome());

      Get.snackbar("Success", "Song deleted successfully",
          backgroundColor: Colors.green, colorText: Colors.white);
    } else {
      updateIsLoading(false);

      Get.snackbar("Failed", responseData["message"],
          backgroundColor: Colors.red);
    }

    update();
  }

  // PLAY SONG
  Future triggerPlay(id, context, index, name, songs) async {
    // updatePlayLoading(true);

    updateAudioSourceList(songs);

    playSong(songs[index]["audio_file"], index);

    showBottomSheet(
        context: context,
        builder: (context) =>
            MusicPlayerBottom(songs: songs, albumName: name, index: index),
        enableDrag: false,
        constraints:
            const BoxConstraints(maxHeight: 75, maxWidth: double.infinity));

    var response = await StereoApiServices().triggerPlayService(id);
    var responseData = response!.data;
    log(responseData.toString());

    if (response.statusCode == 200 || response.statusCode == 204) {
      // updatePlayLoading(false);
    } else {
      // updatePlayLoading(false);

      Get.snackbar("Failed", responseData["message"],
          backgroundColor: Colors.red);
    }

    update();
  }

  // PLAY NEXT SONG

  Future playNext(id, context, index) async {
    updatePlayLoading(true);

    var response = await StereoApiServices().triggerPlayService(id);
    var responseData = response!.data;
    log(responseData.toString());

    if (response.statusCode == 200 || response.statusCode == 204) {
      updatePlayLoading(false);

      playSong(responseData["data"]["audio_file"], index);
    } else {
      updatePlayLoading(false);

      Get.snackbar("Failed", responseData["message"],
          backgroundColor: Colors.red);
    }

    update();
  }

  // LIKE SONG
  Future likeSong(id) async {
    updateItemLoading(true);

    var response = await StereoApiServices().likeSongService(id);
    var responseData = response!.data;
    log(responseData.toString());

    if (response.statusCode == 200 || response.statusCode == 201) {
      updateItemLoading(false);

      Get.snackbar("Success", "Liked song",
          backgroundColor: Colors.green, colorText: Colors.white);
    } else {
      updateItemLoading(false);

      Get.snackbar("Failed", responseData["message"],
          backgroundColor: Colors.red);
    }

    update();
  }

  // DOWNLOAD SONG
  Future downloadSond(id) async {
    updateItemLoading(true);

    var response = await StereoApiServices().downloadSongService(id);
    var responseData = response!.data;
    log(responseData.toString());

    if (response.statusCode == 200 || response.statusCode == 201) {
      updateItemLoading(false);

      Get.snackbar("Success", "Song downloaded successfully",
          backgroundColor: Colors.green, colorText: Colors.white);
    } else {
      updateItemLoading(false);

      Get.snackbar("Failed", responseData["message"],
          backgroundColor: Colors.red, colorText: Colors.white);
    }

    update();
  }

  // GET LIBRARY
  Future getLibrary() async {
    updateIsLoading(true);

    var response = await StereoApiServices().getLibraryService();
    var responseData = response!.data;
    log(responseData.toString());

    if (response.statusCode == 200 || response.statusCode == 204) {
      updateIsLoading(false);

      updatelibraryList(responseData["data"]);
    } else {
      updateIsLoading(false);

      Get.snackbar("Failed", responseData["message"],
          backgroundColor: Colors.red);
    }

    update();
  }

  // GET DOWNLOADED
  Future getDownloadedSongs() async {
    updateIsLoading(true);

    var response = await StereoApiServices().getDownloadedSongsService();
    var responseData = response!.data;
    log(responseData.toString());

    if (response.statusCode == 200 || response.statusCode == 204) {
      updateIsLoading(false);

      _downloadedSongs = responseData["data"];
    } else {
      updateIsLoading(false);

      Get.snackbar("Failed", responseData["message"],
          backgroundColor: Colors.red);
    }

    update();
  }

  // GET RECENTLY PLAYED
  Future getRecentlyPlayed() async {
    updateIsLoading(true);

    var response = await StereoApiServices().getRecentlyPlayedService();
    var responseData = response!.data;
    log(responseData.toString());

    if (response.statusCode == 200 || response.statusCode == 204) {
      updateIsLoading(false);

      _recentlyPlayedSongs = responseData["data"];
    } else {
      updateIsLoading(false);

      Get.snackbar("Failed", responseData["message"],
          backgroundColor: Colors.red);
    }

    update();
  }

  // CREATE PLAYLIST
  Future createPlaylist() async {
    updateIsLoading(true);

    var data = {
      "name": _albumName,
      "description": _albumDescription,
      "cover_image": _coverImage!.path,
    };

    var response = await StereoApiServices().createPlaylistService(data);
    var responseData = response!.data;
    log(responseData.toString());

    if (response.statusCode == 200 || response.statusCode == 201) {
      updateIsLoading(false);

      getAllPlaylist();
      Get.back();
      _coverImage = null;

      Get.snackbar("Success", responseData["message"],
          backgroundColor: Colors.green, colorText: Colors.white);
    } else {
      updateIsLoading(false);

      Get.snackbar("Failed", responseData["message"],
          backgroundColor: Colors.red, colorText: Colors.white);
    }

    update();
  }

  // GET ALL PLAYLIST
  Future getAllPlaylist() async {
    updateIsLoading(true);

    var response = await StereoApiServices().getAllPlaylistService();
    var responseData = response!.data;
    log(responseData.toString());

    if (response.statusCode == 200 || response.statusCode == 204) {
      updateIsLoading(false);

      updatePlaylist(responseData["data"]);
    } else {
      updateIsLoading(false);

      Get.snackbar("Failed", responseData["message"],
          backgroundColor: Colors.red, colorText: Colors.white);
    }

    update();
  }

  // ADD SONG TO PLAYLIST
  Future addSongToPlaylist(id, songid) async {
    updateIsLoading(true);

    log(id.toString());
    log(songid.toString());

    var response =
        await StereoApiServices().addSongToPlaylistService(id, songid);
    var responseData = response!.data;
    log(responseData.toString());

    if (response.statusCode == 200 || response.statusCode == 201) {
      updateIsLoading(false);

      Get.snackbar("Success", responseData["message"],
          backgroundColor: Colors.green, colorText: Colors.white);
    } else {
      updateIsLoading(false);

      Get.snackbar("Failed", responseData["message"],
          backgroundColor: Colors.red, colorText: Colors.white);
    }

    update();
  }
}
