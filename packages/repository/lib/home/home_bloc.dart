import 'package:api/api.dart';
import 'package:api/models/home/post/job_post_model.dart';
import 'package:bloc/bloc.dart';
import 'package:repository/home/home_events.dart';
import 'package:repository/home/home_states.dart';

class HomeBloc extends Bloc<HomeEvents, HomeStates> {
  final HomeApi homeApi;
  static const int pageSize = 20; // Static pageSize set to 20
  int _currentFeedPage = 1;
  int _currentJobPage = 1;
  bool _hasMoreFeeds = true;
  bool _hasMoreJobs = false; // Disabled due to lack of pagination support
  List<dynamic> _allFeeds = [];
  List<JobPost> _allJobPosts = [];

  // Explicit getters to avoid reflection issues
  int get currentFeedPage => _currentFeedPage;
  int get currentJobPage => _currentJobPage;
  bool get hasMoreFeeds => _hasMoreFeeds;
  bool get hasMoreJobs => _hasMoreJobs;

  HomeBloc({required this.homeApi}) : super(HomeInitial()) {
    on<GetHomeFeeds>((event, emit) async {
      emit(HomeLoading());
      try {
        _currentFeedPage = event.page;
        _allFeeds.clear();
        final feeds = await homeApi.getHomeFeeds(
          event.token,
          event.filter,
          event.page,
        );
        _allFeeds.addAll(feeds);
        // Only allow more feeds for non-filtered requests
        _hasMoreFeeds = event.filter == null && feeds.length >= pageSize;
        emit(HomeFeedsFetched(feeds: _allFeeds));
      } catch (e) {
        addError(e);
        emit(HomeFailure(
          message: e is CustomException ? e.message : e.toString(),
          status: e is CustomException ? e.status : false,
        ));
      }
    });

    on<LoadMoreHomeFeeds>((event, emit) async {
      if (event.filter != null || !_hasMoreFeeds) {
        emit(HomeMaxFeedsReached(allFeeds: _allFeeds));
        return;
      }
      try {
        final newFeeds = await homeApi.getHomeFeeds(
          event.token,
          null,
          event.page,
        );
        _allFeeds.addAll(newFeeds);
        _hasMoreFeeds = newFeeds.length >= pageSize;
        if (newFeeds.isEmpty) {
          emit(HomeMaxFeedsReached(allFeeds: _allFeeds));
        } else {
          emit(HomeMoreFeedsLoaded(allFeeds: _allFeeds, newFeeds: newFeeds));
        }
      } catch (e) {
        addError(e);
        emit(HomeMoreFeedsError(
          message: e is CustomException ? e.message : e.toString(),
          currentFeeds: _allFeeds,
        ));
      }
    });

    on<GetJobPosts>((event, emit) async {
      emit(HomeLoading());
      try {
        _currentJobPage = event.page;
        _allJobPosts.clear();
        final response = await homeApi.getJobPosts(event.token);
        final jobPosts = response.data.jobPosts as List<JobPost>;
        _allJobPosts.addAll(jobPosts);
        _hasMoreJobs = false; // No pagination support
        emit(JobPostsFetched(posts: _allJobPosts));
      } catch (e) {
        addError(e);
        emit(HomeFailure(
          message: e is CustomException ? e.message : e.toString(),
          status: e is CustomException ? e.status : false,
        ));
      }
    });

    on<LoadMoreJobPosts>((event, emit) async {
      emit(JobMaxPostsReached(allPosts: _allJobPosts));
    });

    on<UpdateToken>((event, emit) async {
      emit(HomeLoading());
      try {
        final response = await homeApi.updateDeviceToken(
          event.token,
          event.data,
        );
        emit(UpdateTokenState(response: response));
      } catch (e) {
        addError(e);
        emit(HomeFailure(
          message: e is CustomException ? e.message : e.toString(),
          status: e is CustomException ? e.status : false,
        ));
      }
    });
  }
}