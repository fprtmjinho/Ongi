import 'package:ongi_network/enums.dart';

import 'api_util.dart';

@APIGenerate(HttpMethod.PUT, "/auth/password")
class PasswordChange {} // 비밀번호 변경

@APIGenerate(HttpMethod.POST, "/auth/verify-phone")
class SendSms {} // 문자 인증번호 보내기

@APIGenerate(HttpMethod.POST, "/auth/verify-phone/confirm")
class CheckSmsCode {} // 인증번호 확인

@APIGenerate(HttpMethod.POST, "/auth/token/reissue")
class ReissueToken {} // accessToken 재발급

@APIGenerate(HttpMethod.POST, "/auth/signup")
class SignUp {} // 회원가입

@APIGenerate(HttpMethod.POST, "/auth/login")
class Login {} // 로그인

@APIGenerate(HttpMethod.GET, "/auth/id/duplicate")
class IdDuplicate {} // 아이디 중복 확인

@APIGenerate(HttpMethod.GET, "/auth/find-id")
class FindId {} // 아이디 조회

@APIGenerate(HttpMethod.POST, "/auth/agreements")
class Agreements {}

@APIGenerate(HttpMethod.PUT, "/medications/meal-based/{medicationId}")
class MealMedicationFix {} // 식전/식후 약 수정

@APIGenerate(HttpMethod.PUT, "/medications/fixed-time/{medicationId}")
class TimeMedicationFix {} // 정시 복용 약 수정

@APIGenerate(HttpMethod.POST, "/medications/meal-based")
class MealMedicationAdd {} // 식전/식후 약 등록

@APIGenerate(HttpMethod.POST, "/medications/fixed-time")
class TimeMedicationAdd {} // 정시 복용 약 등록

@APIGenerate(HttpMethod.DELETE, "/medications/{medicationId}")
class TimeMedicationDelete {} // 복용 약 정보 삭제

@APIGenerate(HttpMethod.PUT, "/medication-schedules/{scheduleId}")
class MedicationSchedules {} // 복약 여부 체크

@APIGenerate(HttpMethod.POST, "/user/voice/record")
class VoiceRecord {} // 보호자 목소리 녹음하기

@APIGenerate(HttpMethod.POST, "/user/guardian-agreement")
class GuardianAgreement {} // 보호자 최초 로그인시 개인정보 약관 동의

@APIGenerate(HttpMethod.GET, "/user/voice")
class GetVoice {} // 목소리 녹음 조희

@APIGenerate(HttpMethod.DELETE, "/user/voice")
class DeleteVoice {} // 보호자 음성 삭제

@APIGenerate(HttpMethod.GET, "/user/medications")
class GetUserMedication {} // 사용자의 모든 약 정보 조회

@APIGenerate(HttpMethod.GET, "/user/medication-schedules/by-range")
class TodayMedicationSchedule {} // 오늘 복약 스케줄 조회

@APIGenerate(HttpMethod.GET, "/user/medication-schedules/today")
class GetUnmedicatedDate {} // 날짜 범위 내 복약을 하지 않은 날짜 리스트 조회

@APIGenerate(HttpMethod.GET, "/user/medication-schedules/by-date")
class SelectDateSchedule {} // 특정 날짜 복약 스케줄 조회

@APIGenerate(HttpMethod.GET, "/user/me")
class GetCurrentUser {} // 유저 정보 조회

@APIGenerate(HttpMethod.DELETE, "/user")
class DeleteUser {} // 보호자 음성 삭제

@APIGenerate(HttpMethod.POST, "/user-schedule/ignore-cnt")
class SetIgnoreCount {} // 사용자 ignoreCnt 설정

@APIGenerate(HttpMethod.POST, "/notifications/next/deny")
class DenyAndNextSchedule {} // 현재 표시된 스케줄 'flase'처리 후, 다음 스케줄 조회합니다

@APIGenerate(HttpMethod.POST, "/notifications/next/confirm")
class ConfirmAndNextSchedule {} // 현재 표시된 스케줄 'true'처리 후, 다음 스케줄 조회합니다

@APIGenerate(HttpMethod.POST, "/notifications")
class GetUpcomingSchedule {} //  다음 임박 스케줄을 조회합니다

@APIGenerate(HttpMethod.POST, "/meals/new-meal")
class AddNewMeal {} // 식사 정보 등록

@APIGenerate(HttpMethod.GET, "/meals/all")
class GetAllMeal {} // 사용자의 모든 식사 정보 조회

@APIGenerate(HttpMethod.DELETE, "/meals/delete/{mealId}")
class DeleteMeal {} // 식사 정보 삭제

@APIGenerate(HttpMethod.POST, "/api/push-alarm/subscription/subscribe")
class SubscribePushToken {} // 프론트엔드에서 전달된 registration Token과 유저를 매핑 저장

@APIGenerate(HttpMethod.POST, "/api/push-alarm/subscription/send")
class GetSubscribeToken {} // 구독 토큰을 조회

@APIGenerate(HttpMethod.PATCH, "meal-schedules/{scheduleId}/status")
class SetMealStatus {} // 단일 식사 스케줄 상태 업데이트

@APIGenerate(HttpMethod.PATCH, "/meal-schedules/today/status")
class UpdateTodayMealStatus {} // 복수 식사 스케줄 상태 업데이트

@APIGenerate(HttpMethod.GET, "/meal-schedules/today")
class GetTodayMealSchedule {} // 금일 식사 일정 조회

@APIGenerate(HttpMethod.GET, "/meal-schedules/today")
class GetMealScheduleByTerm {} // 기간 내의 식사 일정 조회

@APIGenerate(HttpMethod.GET, "/meal-schedules/by-date")
class GetMealScheduleByDate {} // 특정 날짜 식사 일정 조회

@APIGenerate(HttpMethod.GET, "/calendar/missed")
class MissedScheduleByMonth {} // 한 달 단위 누락 스케줄 조회

@APIGenerate(HttpMethod.GET, "/user-schedule/all")
class GetAllUserSchedule {}

@APIGenerate(HttpMethod.GET, "/user-schedule/today")
class GetTodayUserSchedule {}

@APIGenerate(HttpMethod.GET, "/user-schedule/by-range")
class GetMonthUserSchedule {}

@APIGenerate(HttpMethod.GET, "/user-schedule/by-date")
class GetDateUserSchedule {}

@APIGenerate(HttpMethod.POST, "/ai/generate/feedback")
class GetStepAI {}

@APIGenerate(HttpMethod.GET, "/notification")
class GetNotification {}

@APIGenerate(HttpMethod.POST, "/notification/next/confirm")
class ConfirmNotification {}

@APIGenerate(HttpMethod.POST, "/notification/next/deny")
class DenyNotification {}

@APIGenerate(HttpMethod.POST, "/devices/register")
class RegisterFCM {}