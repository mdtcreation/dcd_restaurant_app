sealed class ReviewAddState {}

class ReviewAddNoneState extends ReviewAddState {}

class ReviewAddLoadingState extends ReviewAddState {}

class ReviewAddErrorState extends ReviewAddState {
  final String message;

  ReviewAddErrorState(this.message);
}

class ReviewAddSuccessState extends ReviewAddState {}
