part of 'signup_as_customer_cubit.dart';

abstract class SignupAsCustomerState extends Equatable {
  const SignupAsCustomerState();

  @override
  List<Object> get props => [];
}

class SignupAsCustomerInitial extends SignupAsCustomerState {
  const SignupAsCustomerInitial();
}

class StepChanged extends SignupAsCustomerState {
  final int currentStep;
  final String email;
  final String? phone;

  const StepChanged({required this.currentStep, required this.email, this.phone});

  @override
  List<Object> get props => [currentStep, email, phone ?? ''];
}

class SignupAsCustomerLoading extends SignupAsCustomerState {
  const SignupAsCustomerLoading();
}

class SignupAsCustomerSuccess extends SignupAsCustomerState {
  final UserEntity user;

  const SignupAsCustomerSuccess(this.user);

  @override
  List<Object> get props => [user];
}

class SignupAsCustomerError extends SignupAsCustomerState {
  final String message;

  const SignupAsCustomerError(this.message);

  @override
  List<Object> get props => [message];
}

class ImagePicked extends SignupAsCustomerState {
  final File imageFile;

  const ImagePicked(this.imageFile);

  @override
  List<Object> get props => [imageFile];
}

class OTPSent extends SignupAsCustomerState {
  final String email;
  final DateTime sentAt;

  const OTPSent(this.email, this.sentAt);

  @override
  List<Object> get props => [email, sentAt];
}

class OTPVerified extends SignupAsCustomerState {
  const OTPVerified();
}

class ImageLoading extends SignupAsCustomerState {
  const ImageLoading();
}

class ImageError extends SignupAsCustomerState {
  final String message;

  const ImageError(this.message);

  @override
  List<Object> get props => [message];
}
