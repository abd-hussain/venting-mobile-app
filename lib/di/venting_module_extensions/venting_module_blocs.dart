import 'package:get_it/get_it.dart';
import 'package:preferences/preferences.dart';
import 'package:venting_mobile_app/di/venting_module.dart';
import 'package:venting_mobile_app/domain/usecase/accept_listener_session_request_usecase.dart';
import 'package:venting_mobile_app/domain/usecase/acknowledge_listener_first_session_tutorial_usecase.dart';
import 'package:venting_mobile_app/domain/usecase/add_ventor_favorite_listener_usecase.dart';
import 'package:venting_mobile_app/domain/usecase/auth_change_password_usecase.dart';
import 'package:venting_mobile_app/domain/usecase/auth_check_email_usecase.dart';
import 'package:venting_mobile_app/domain/usecase/auth_delete_account_usecase.dart';
import 'package:venting_mobile_app/domain/usecase/auth_forgot_password_usecase.dart';
import 'package:venting_mobile_app/domain/usecase/auth_login_usecase.dart';
import 'package:venting_mobile_app/domain/usecase/auth_logout_usecase.dart';
import 'package:venting_mobile_app/domain/usecase/auth_me_usecase.dart';
import 'package:venting_mobile_app/domain/usecase/auth_register_usecase.dart';
import 'package:venting_mobile_app/domain/usecase/auth_social_usecase.dart';
import 'package:venting_mobile_app/domain/usecase/book_session_usecase.dart';
import 'package:venting_mobile_app/domain/usecase/cancel_ventor_session_usecase.dart';
import 'package:venting_mobile_app/domain/usecase/clear_auth_session_usecase.dart';
import 'package:venting_mobile_app/domain/usecase/complete_listener_training_module_usecase.dart';
import 'package:venting_mobile_app/domain/usecase/decline_listener_session_request_usecase.dart';
import 'package:venting_mobile_app/domain/usecase/delete_listener_notification_usecase.dart';
import 'package:venting_mobile_app/domain/usecase/delete_ventor_notification_usecase.dart';
import 'package:venting_mobile_app/domain/usecase/end_session_usecase.dart';
import 'package:venting_mobile_app/domain/usecase/get_cached_auth_me_usecase.dart';
import 'package:venting_mobile_app/domain/usecase/get_listener_availability_usecase.dart';
import 'package:venting_mobile_app/domain/usecase/get_listener_dashboard_usecase.dart';
import 'package:venting_mobile_app/domain/usecase/get_listener_earnings_overview_usecase.dart';
import 'package:venting_mobile_app/domain/usecase/get_listener_notification_preferences_usecase.dart';
import 'package:venting_mobile_app/domain/usecase/get_listener_notifications_usecase.dart';
import 'package:venting_mobile_app/domain/usecase/get_listener_online_status_usecase.dart';
import 'package:venting_mobile_app/domain/usecase/get_listener_payment_payouts_usecase.dart';
import 'package:venting_mobile_app/domain/usecase/get_listener_payout_history_usecase.dart';
import 'package:venting_mobile_app/domain/usecase/get_listener_privacy_usecase.dart';
import 'package:venting_mobile_app/domain/usecase/get_listener_profile_usecase.dart';
import 'package:venting_mobile_app/domain/usecase/get_listener_reviews_usecase.dart';
import 'package:venting_mobile_app/domain/usecase/get_listener_sessions_overview_usecase.dart';
import 'package:venting_mobile_app/domain/usecase/get_listener_setup_progress_usecase.dart';
import 'package:venting_mobile_app/domain/usecase/get_listener_slots_usecase.dart';
import 'package:venting_mobile_app/domain/usecase/get_listener_training_usecase.dart';
import 'package:venting_mobile_app/domain/usecase/get_ventor_booked_session_detail_usecase.dart';
import 'package:venting_mobile_app/domain/usecase/get_ventor_booked_sessions_usecase.dart';
import 'package:venting_mobile_app/domain/usecase/get_ventor_find_listeners_usecase.dart';
import 'package:venting_mobile_app/domain/usecase/get_ventor_home_usecase.dart';
import 'package:venting_mobile_app/domain/usecase/get_ventor_invites_overview_usecase.dart';
import 'package:venting_mobile_app/domain/usecase/get_ventor_listener_profile_usecase.dart';
import 'package:venting_mobile_app/domain/usecase/get_ventor_mood_journey_usecase.dart';
import 'package:venting_mobile_app/domain/usecase/get_ventor_notification_preferences_usecase.dart';
import 'package:venting_mobile_app/domain/usecase/get_ventor_notifications_usecase.dart';
import 'package:venting_mobile_app/domain/usecase/get_ventor_point_packages_usecase.dart';
import 'package:venting_mobile_app/domain/usecase/get_ventor_profile_overview_usecase.dart';
import 'package:venting_mobile_app/domain/usecase/get_ventor_reward_trades_usecase.dart';
import 'package:venting_mobile_app/domain/usecase/get_ventor_rewards_usecase.dart';
import 'package:venting_mobile_app/domain/usecase/join_session_usecase.dart';
import 'package:venting_mobile_app/domain/usecase/mark_all_listener_notifications_read_usecase.dart';
import 'package:venting_mobile_app/domain/usecase/mark_all_ventor_notifications_read_usecase.dart';
import 'package:venting_mobile_app/domain/usecase/purchase_ventor_points_usecase.dart';
import 'package:venting_mobile_app/domain/usecase/redeem_ventor_reward_usecase.dart';
import 'package:venting_mobile_app/domain/usecase/remove_ventor_favorite_listener_usecase.dart';
import 'package:venting_mobile_app/domain/usecase/request_listener_payout_usecase.dart';
import 'package:venting_mobile_app/domain/usecase/sign_in_with_apple_usecase.dart';
import 'package:venting_mobile_app/domain/usecase/sign_in_with_google_usecase.dart';
import 'package:venting_mobile_app/domain/usecase/submit_listener_session_feedback_usecase.dart';
import 'package:venting_mobile_app/domain/usecase/submit_listener_session_report_usecase.dart';
import 'package:venting_mobile_app/domain/usecase/submit_ventor_mood_checkin_usecase.dart';
import 'package:venting_mobile_app/domain/usecase/submit_ventor_session_rating_usecase.dart';
import 'package:venting_mobile_app/domain/usecase/submit_ventor_session_report_usecase.dart';
import 'package:venting_mobile_app/domain/usecase/update_listener_about_me_usecase.dart';
import 'package:venting_mobile_app/domain/usecase/update_listener_availability_day_usecase.dart';
import 'package:venting_mobile_app/domain/usecase/update_listener_availability_usecase.dart';
import 'package:venting_mobile_app/domain/usecase/update_listener_avatar_usecase.dart';
import 'package:venting_mobile_app/domain/usecase/update_listener_notification_preferences_usecase.dart';
import 'package:venting_mobile_app/domain/usecase/update_listener_online_status_usecase.dart';
import 'package:venting_mobile_app/domain/usecase/update_listener_payout_method_usecase.dart';
import 'package:venting_mobile_app/domain/usecase/update_listener_phone_usecase.dart';
import 'package:venting_mobile_app/domain/usecase/update_listener_privacy_usecase.dart';
import 'package:venting_mobile_app/domain/usecase/update_listener_profile_usecase.dart';
import 'package:venting_mobile_app/domain/usecase/update_listener_voice_intro_usecase.dart';
import 'package:venting_mobile_app/domain/usecase/update_ventor_notification_preferences_usecase.dart';
import 'package:venting_mobile_app/domain/usecase/update_ventor_profile_usecase.dart';
import 'package:venting_mobile_app/presentation/auth/auth_screen.dart';
import 'package:venting_mobile_app/presentation/auth/bloc/auth_bloc.dart';
import 'package:venting_mobile_app/presentation/auth/bloc/email_registration_bloc.dart';
import 'package:venting_mobile_app/presentation/auth/bloc/forgot_password_bloc.dart';
import 'package:venting_mobile_app/presentation/auth/forgot_password_screen.dart';
import 'package:venting_mobile_app/presentation/change_password/bloc/change_password_bloc.dart';
import 'package:venting_mobile_app/presentation/home/listener/availability/bloc/listener_availability_bloc.dart';
import 'package:venting_mobile_app/presentation/home/listener/call/bloc/listener_call_end/listener_call_end_bloc.dart';
import 'package:venting_mobile_app/presentation/home/listener/call/bloc/listener_call_join/listener_call_join_bloc.dart';
import 'package:venting_mobile_app/presentation/home/listener/call/bloc/listener_call_rating/listener_call_rating_bloc.dart';
import 'package:venting_mobile_app/presentation/home/listener/call/bloc/listener_call_report/listener_call_report_bloc.dart';
import 'package:venting_mobile_app/presentation/home/listener/dashboard/bloc/listener_dashboard/listener_dashboard_bloc.dart';
import 'package:venting_mobile_app/presentation/home/listener/dashboard/bloc/listener_first_session_tutorial/listener_first_session_tutorial_bloc.dart';
import 'package:venting_mobile_app/presentation/home/listener/dashboard/bloc/listener_notifications/listener_notifications_bloc.dart';
import 'package:venting_mobile_app/presentation/home/listener/dashboard/bloc/listener_training/listener_training_bloc.dart';
import 'package:venting_mobile_app/presentation/home/listener/earnings/bloc/listener_earnings/listener_earnings_bloc.dart';
import 'package:venting_mobile_app/presentation/home/listener/profile/bloc/edit_phone/edit_phone_bloc.dart';
import 'package:venting_mobile_app/presentation/home/listener/profile/bloc/listener_profile/listener_profile_bloc.dart';
import 'package:venting_mobile_app/presentation/home/listener/profile/bloc/notification_preferences/listener_notification_preferences_bloc.dart';
import 'package:venting_mobile_app/presentation/home/listener/profile/bloc/payment_payouts/listener_payment_payouts_bloc.dart';
import 'package:venting_mobile_app/presentation/home/listener/profile/bloc/payout_history/listener_payout_history_bloc.dart';
import 'package:venting_mobile_app/presentation/home/listener/profile/bloc/privacy_visibility/listener_privacy_visibility_bloc.dart';
import 'package:venting_mobile_app/presentation/home/listener/sessions/bloc/listener_sessions/listener_sessions_bloc.dart';
import 'package:venting_mobile_app/presentation/home/ventor/call/bloc/ventor_call_end/ventor_call_end_bloc.dart';
import 'package:venting_mobile_app/presentation/home/ventor/call/bloc/ventor_call_join/ventor_call_join_bloc.dart';
import 'package:venting_mobile_app/presentation/home/ventor/call/bloc/ventor_call_rating/ventor_call_rating_bloc.dart';
import 'package:venting_mobile_app/presentation/home/ventor/call/bloc/ventor_call_report/ventor_call_report_bloc.dart';
import 'package:venting_mobile_app/presentation/home/ventor/dashboard/bloc/ventor_dashboard/ventor_dashboard_bloc.dart';
import 'package:venting_mobile_app/presentation/home/ventor/dashboard/bloc/ventor_notifications_bloc.dart';
import 'package:venting_mobile_app/presentation/home/ventor/profile/bloc/notification_preferences/ventor_notification_preferences_bloc.dart';
import 'package:venting_mobile_app/presentation/home/ventor/profile/bloc/ventor_profile/ventor_profile_bloc.dart';
import 'package:venting_mobile_app/presentation/home/ventor/rewards/bloc/ventor_buy_points/ventor_buy_points_bloc.dart';
import 'package:venting_mobile_app/presentation/home/ventor/rewards/bloc/ventor_invites/ventor_invites_bloc.dart';
import 'package:venting_mobile_app/presentation/home/ventor/rewards/bloc/ventor_rewards/ventor_rewards_bloc.dart';
import 'package:venting_mobile_app/presentation/home/ventor/sessions/bloc/ventor_booked_session_detail/ventor_booked_session_detail_bloc.dart';
import 'package:venting_mobile_app/presentation/home/ventor/sessions/bloc/ventor_booked_sessions/ventor_booked_sessions_bloc.dart';
import 'package:venting_mobile_app/presentation/home/ventor/sessions/bloc/ventor_booking/ventor_booking_bloc.dart';
import 'package:venting_mobile_app/presentation/home/ventor/sessions/bloc/ventor_find_listeners/ventor_find_listeners_bloc.dart';
import 'package:venting_mobile_app/presentation/home/ventor/sessions/bloc/ventor_listener_profile/ventor_listener_profile_bloc.dart';
import 'package:venting_mobile_app/presentation/home/ventor/sessions/bloc/ventor_slots/ventor_slots_bloc.dart';
import 'package:venting_mobile_app/presentation/home/ventor/sessions/ventor_sessions_models.dart';
import 'package:venting_mobile_app/presentation/splash/bloc/splash_bloc.dart';
import 'package:venting_mobile_app/shared_widgets/bottom_sheets/logout_delete_account_confirm/bloc/logout_delete_account_confirm_bloc.dart';

/// Blocs mixin for VentingModule
/// Handles all bloc factory methods
mixin VentingModuleBlocs on VentingModule {
  /// Registers all bloc dependencies
  void registerBlocs(GetIt getIt) {
    getIt.registerFactory<SplashBloc>(
      () => SplashBloc(
        getIt<VentingPreferences>(),
        getIt<AuthMeUsecase>(),
        getIt<GetCachedAuthMeUsecase>(),
        getIt<ClearAuthSessionUsecase>(),
      ),
    );
    getIt.registerFactoryParam<EmailRegistrationBloc, AuthUserType, void>(
      (userType, _) => EmailRegistrationBloc(
        getIt<AuthCheckEmailUsecase>(),
        getIt<AuthRegisterUsecase>(),
        getIt<AuthLoginUsecase>(),
        getIt<AuthMeUsecase>(),
        getIt<VentingPreferences>(),
        userType: userType,
      ),
    );
    getIt.registerFactoryParam<AuthBloc, AuthUserType, void>(
      (userType, _) => AuthBloc(
        getIt<SignInWithGoogleUsecase>(),
        getIt<SignInWithAppleUsecase>(),
        getIt<AuthCheckEmailUsecase>(),
        getIt<AuthSocialUsecase>(),
        getIt<AuthMeUsecase>(),
        getIt<VentingPreferences>(),
        userType: userType,
      ),
    );
    getIt.registerFactoryParam<
      ForgotPasswordBloc,
      ForgotPasswordRouteArgs,
      void
    >(
      (args, _) => ForgotPasswordBloc(
        getIt<AuthForgotPasswordUsecase>(),
        email: args.email,
        userType: args.userType,
      ),
    );
    getIt.registerFactory<ChangePasswordBloc>(
      () => ChangePasswordBloc(getIt<AuthChangePasswordUsecase>()),
    );
    getIt.registerFactory<EditPhoneBloc>(
      () => EditPhoneBloc(getIt<UpdateListenerPhoneUsecase>()),
    );
    getIt.registerFactory<ListenerAvailabilityBloc>(
      () => ListenerAvailabilityBloc(
        getIt<GetListenerOnlineStatusUsecase>(),
        getIt<UpdateListenerOnlineStatusUsecase>(),
        getIt<GetListenerAvailabilityUsecase>(),
        getIt<UpdateListenerAvailabilityUsecase>(),
        getIt<UpdateListenerAvailabilityDayUsecase>(),
      ),
    );
    getIt.registerFactory<ListenerProfileBloc>(
      () => ListenerProfileBloc(
        getIt<GetListenerProfileUsecase>(),
        getIt<GetListenerReviewsUsecase>(),
        getIt<UpdateListenerAvatarUsecase>(),
        getIt<UpdateListenerAboutMeUsecase>(),
        getIt<UpdateListenerVoiceIntroUsecase>(),
        getIt<UpdateListenerProfileUsecase>(),
      ),
    );
    getIt.registerFactory<ListenerNotificationPreferencesBloc>(
      () => ListenerNotificationPreferencesBloc(
        getIt<GetListenerNotificationPreferencesUsecase>(),
        getIt<UpdateListenerNotificationPreferencesUsecase>(),
      ),
    );
    getIt.registerFactory<ListenerNotificationsBloc>(
      () => ListenerNotificationsBloc(
        getIt<GetListenerNotificationsUsecase>(),
        getIt<MarkAllListenerNotificationsReadUsecase>(),
        getIt<DeleteListenerNotificationUsecase>(),
      ),
    );
    getIt.registerFactory<ListenerDashboardBloc>(
      () => ListenerDashboardBloc(
        getIt<GetListenerSetupProgressUsecase>(),
        getIt<GetListenerDashboardUsecase>(),
        getIt<GetListenerProfileUsecase>(),
        getIt<GetCachedAuthMeUsecase>(),
        getIt<UpdateListenerOnlineStatusUsecase>(),
      ),
    );
    getIt.registerFactory<ListenerEarningsBloc>(
      () => ListenerEarningsBloc(
        getIt<GetListenerEarningsOverviewUsecase>(),
        getIt<GetListenerSetupProgressUsecase>(),
      ),
    );
    getIt.registerFactory<ListenerSessionsBloc>(
      () => ListenerSessionsBloc(
        getIt<GetListenerSessionsOverviewUsecase>(),
        getIt<AcceptListenerSessionRequestUsecase>(),
        getIt<DeclineListenerSessionRequestUsecase>(),
      ),
    );
    getIt.registerFactory<ListenerCallRatingBloc>(
      () =>
          ListenerCallRatingBloc(getIt<SubmitListenerSessionFeedbackUsecase>()),
    );
    getIt.registerFactory<ListenerCallJoinBloc>(
      () => ListenerCallJoinBloc(getIt<JoinSessionUsecase>()),
    );
    getIt.registerFactory<ListenerCallEndBloc>(
      () => ListenerCallEndBloc(getIt<EndSessionUsecase>()),
    );
    getIt.registerFactory<ListenerCallReportBloc>(
      () => ListenerCallReportBloc(getIt<SubmitListenerSessionReportUsecase>()),
    );
    getIt.registerFactory<VentorCallReportBloc>(
      () => VentorCallReportBloc(getIt<SubmitVentorSessionReportUsecase>()),
    );
    getIt.registerFactory<VentorCallJoinBloc>(
      () => VentorCallJoinBloc(getIt<JoinSessionUsecase>()),
    );
    getIt.registerFactory<VentorCallEndBloc>(
      () => VentorCallEndBloc(getIt<EndSessionUsecase>()),
    );
    getIt.registerFactory<VentorCallRatingBloc>(
      () => VentorCallRatingBloc(getIt<SubmitVentorSessionRatingUsecase>()),
    );
    getIt.registerFactory<ListenerTrainingBloc>(
      () => ListenerTrainingBloc(
        getIt<GetListenerTrainingUsecase>(),
        getIt<CompleteListenerTrainingModuleUsecase>(),
      ),
    );
    getIt.registerFactory<ListenerFirstSessionTutorialBloc>(
      () => ListenerFirstSessionTutorialBloc(
        getIt<AcknowledgeListenerFirstSessionTutorialUsecase>(),
      ),
    );
    getIt.registerFactory<VentorNotificationsBloc>(
      () => VentorNotificationsBloc(
        getIt<GetVentorNotificationsUsecase>(),
        getIt<MarkAllVentorNotificationsReadUsecase>(),
        getIt<DeleteVentorNotificationUsecase>(),
      ),
    );
    getIt.registerFactory<VentorDashboardBloc>(
      () => VentorDashboardBloc(
        getIt<GetVentorHomeUsecase>(),
        getIt<GetVentorRewardsUsecase>(),
        getIt<GetVentorMoodJourneyUsecase>(),
        getIt<SubmitVentorMoodCheckinUsecase>(),
        getIt<RedeemVentorRewardUsecase>(),
      ),
    );
    getIt.registerFactory<VentorFindListenersBloc>(
      () => VentorFindListenersBloc(
        getIt<GetVentorFindListenersUsecase>(),
        getIt<AddVentorFavoriteListenerUsecase>(),
        getIt<RemoveVentorFavoriteListenerUsecase>(),
      ),
    );
    getIt.registerFactory<VentorBookedSessionsBloc>(
      () => VentorBookedSessionsBloc(getIt<GetVentorBookedSessionsUsecase>()),
    );
    getIt.registerFactoryParam<
      VentorBookedSessionDetailBloc,
      VentorBookedSession,
      void
    >(
      (session, _) => VentorBookedSessionDetailBloc(
        getIt<GetVentorBookedSessionDetailUsecase>(),
        getIt<CancelVentorSessionUsecase>(),
        initialSession: session,
      ),
    );
    getIt.registerFactoryParam<
      VentorListenerProfileBloc,
      VentorFindListener,
      void
    >(
      (listener, _) => VentorListenerProfileBloc(
        getIt<GetVentorListenerProfileUsecase>(),
        getIt<AddVentorFavoriteListenerUsecase>(),
        getIt<RemoveVentorFavoriteListenerUsecase>(),
        initialListener: listener,
      ),
    );
    getIt.registerFactoryParam<VentorSlotsBloc, String, int>(
      (listenerId, durationMinutes) => VentorSlotsBloc(
        getIt<GetListenerSlotsUsecase>(),
        listenerId: listenerId,
        durationMinutes: durationMinutes,
      ),
    );
    getIt.registerFactoryParam<
      VentorBookingBloc,
      ({String listenerId, int durationMinutes, DateTime scheduledAt}),
      void
    >(
      (args, _) => VentorBookingBloc(
        getIt<BookSessionUsecase>(),
        listenerId: args.listenerId,
        durationMinutes: args.durationMinutes,
        scheduledAt: args.scheduledAt,
      ),
    );
    getIt.registerFactory<VentorProfileBloc>(
      () => VentorProfileBloc(
        getIt<GetVentorProfileOverviewUsecase>(),
        getIt<UpdateVentorProfileUsecase>(),
      ),
    );
    getIt.registerFactory<VentorRewardsBloc>(
      () => VentorRewardsBloc(
        getIt<GetVentorRewardsUsecase>(),
        getIt<GetVentorRewardTradesUsecase>(),
        getIt<RedeemVentorRewardUsecase>(),
      ),
    );
    getIt.registerFactory<VentorInvitesBloc>(
      () => VentorInvitesBloc(getIt<GetVentorInvitesOverviewUsecase>()),
    );
    getIt.registerFactory<VentorBuyPointsBloc>(
      () => VentorBuyPointsBloc(
        getIt<GetVentorPointPackagesUsecase>(),
        getIt<PurchaseVentorPointsUsecase>(),
      ),
    );
    getIt.registerFactory<VentorNotificationPreferencesBloc>(
      () => VentorNotificationPreferencesBloc(
        getIt<GetVentorNotificationPreferencesUsecase>(),
        getIt<UpdateVentorNotificationPreferencesUsecase>(),
      ),
    );
    getIt.registerFactory<ListenerPrivacyVisibilityBloc>(
      () => ListenerPrivacyVisibilityBloc(
        getIt<GetListenerPrivacyUsecase>(),
        getIt<UpdateListenerPrivacyUsecase>(),
      ),
    );
    getIt.registerFactory<ListenerPaymentPayoutsBloc>(
      () => ListenerPaymentPayoutsBloc(
        getIt<GetListenerPaymentPayoutsUsecase>(),
        getIt<UpdateListenerPayoutMethodUsecase>(),
        getIt<RequestListenerPayoutUsecase>(),
      ),
    );
    getIt.registerFactory<ListenerPayoutHistoryBloc>(
      () => ListenerPayoutHistoryBloc(getIt<GetListenerPayoutHistoryUsecase>()),
    );
    getIt.registerFactory<LogoutDeleteAccountConfirmBloc>(
      () => LogoutDeleteAccountConfirmBloc(
        getIt<AuthLogoutUsecase>(),
        getIt<AuthDeleteAccountUsecase>(),
        getIt<ClearAuthSessionUsecase>(),
      ),
    );
  }
}
