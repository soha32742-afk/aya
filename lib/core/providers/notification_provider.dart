import 'package:flutter/foundation.dart';
import '../../shared/models/notification_model.dart';

class NotificationProvider extends ChangeNotifier {
  List<NotificationModel> _notifications = [];
  final bool _isLoading = false;

  NotificationProvider() {
    _initializeMockNotifications();
  }

  // Getters
  List<NotificationModel> get notifications => _notifications;
  List<NotificationModel> get unreadNotifications => 
      _notifications.where((n) => !n.isRead).toList();
  int get unreadCount => unreadNotifications.length;
  bool get isLoading => _isLoading;

  void _initializeMockNotifications() {
    final now = DateTime.now();
    
    _notifications = [
      NotificationModel(
        id: '1',
        type: NotificationType.bidUpdate,
        title: 'مزايدة جديدة على مزادك!',
        message: 'تم وضع مزايدة جديدة بقيمة 1,250 ريال على iPhone 15 Pro Max الخاص بك.',
        timestamp: now.subtract(const Duration(minutes: 5)),
        isRead: false,
        relatedId: '1',
        actionUrl: '/auction/1',
      ),
      
      NotificationModel(
        id: '2',
        type: NotificationType.auctionWon,
        title: 'مبروك! فزت بالمزاد',
        message: 'لقد فزت بمزاد MacBook Air M2 بقيمة 890 ريال. يرجى التواصل مع البائع.',
        timestamp: now.subtract(const Duration(hours: 2)),
        isRead: false,
        relatedId: '2',
        actionUrl: '/auction/2',
      ),
      
      NotificationModel(
        id: '3',
        type: NotificationType.auctionLost,
        title: 'خسرت المزاد',
        message: 'للأسف، تم تجاوز مزايدتك على تويوتا كامري 2022. المبلغ الفائز: 18,500 ريال.',
        timestamp: now.subtract(const Duration(hours: 6)),
        isRead: true,
        relatedId: '3',
        actionUrl: '/auction/3',
      ),
      
      NotificationModel(
        id: '4',
        type: NotificationType.auctionEnding,
        title: 'المزاد ينتهي قريباً!',
        message: 'باقي 6 ساعات على انتهاء مزاد iPhone 15 Pro Max وأنت المزايد الأعلى حالياً!',
        timestamp: now.subtract(const Duration(hours: 12)),
        isRead: false,
        relatedId: '1',
        actionUrl: '/auction/1',
      ),
      
      NotificationModel(
        id: '5',
        type: NotificationType.newAuction,
        title: 'مزاد جديد في فئتك المفضلة',
        message: 'تم إضافة مزاد جديد: ساعة رولكس سابمارينر في فئة الأزياء والمجوهرات.',
        timestamp: now.subtract(const Duration(days: 1)),
        isRead: true,
        relatedId: '5',
        actionUrl: '/auction/5',
      ),
      
      NotificationModel(
        id: '6',
        type: NotificationType.bidUpdate,
        title: 'تم تجاوز مزايدتك',
        message: 'تم تجاوز مزايدتك على BMW X3 2020. المبلغ الحالي: 26,800 ريال.',
        timestamp: now.subtract(const Duration(days: 1, hours: 4)),
        isRead: true,
        relatedId: '4',
        actionUrl: '/auction/4',
      ),
      
      NotificationModel(
        id: '7',
        type: NotificationType.priceReduction,
        title: 'تخفيض في السعر!',
        message: 'تم تخفيض السعر الابتدائي لطقم غرفة الجلوس الإيطالي إلى 1,500 ريال.',
        timestamp: now.subtract(const Duration(days: 2)),
        isRead: false,
        relatedId: '6',
        actionUrl: '/auction/6',
      ),
      
      NotificationModel(
        id: '8',
        type: NotificationType.system,
        title: 'تحديث التطبيق',
        message: 'متوفر تحديث جديد للتطبيق مع ميزات محسنة وتحسينات في الأداء.',
        timestamp: now.subtract(const Duration(days: 3)),
        isRead: true,
        relatedId: null,
        actionUrl: '/settings/updates',
      ),
      
      NotificationModel(
        id: '9',
        type: NotificationType.auctionEnding,
        title: 'المزاد ينتهي اليوم',
        message: 'ينتهي مزاد الدراجة الهوائية Trek اليوم في الساعة 8 مساءً.',
        timestamp: now.subtract(const Duration(days: 3, hours: 6)),
        isRead: true,
        relatedId: '8',
        actionUrl: '/auction/8',
      ),
      
      NotificationModel(
        id: '10',
        type: NotificationType.newFollower,
        title: 'متابع جديد',
        message: 'بدأ أحمد الشمري بمتابعة حسابك وأنشطة المزادات الخاصة بك.',
        timestamp: now.subtract(const Duration(days: 4)),
        isRead: true,
        relatedId: null,
        actionUrl: '/profile/followers',
      ),
      
      NotificationModel(
        id: '11',
        type: NotificationType.bidUpdate,
        title: 'مزايدة جديدة',
        message: 'تم وضع مزايدة 750 ريال على مجموعة العملات المعدنية النادرة.',
        timestamp: now.subtract(const Duration(days: 5)),
        isRead: true,
        relatedId: '10',
        actionUrl: '/auction/10',
      ),
      
      NotificationModel(
        id: '12',
        type: NotificationType.auctionApproved,
        title: 'تم قبول مزادك',
        message: 'تم قبول ونشر مزادك "مجموعة كتب أدبية نادرة" بنجاح.',
        timestamp: now.subtract(const Duration(days: 6)),
        isRead: true,
        relatedId: '9',
        actionUrl: '/auction/9',
      ),
    ];
    
    notifyListeners();
  }

  // Mark notification as read
  void markAsRead(String notificationId) {
    final index = _notifications.indexWhere((n) => n.id == notificationId);
    if (index != -1) {
      _notifications[index] = _notifications[index].copyWith(isRead: true);
      notifyListeners();
    }
  }

  // Mark all notifications as read
  void markAllAsRead() {
    _notifications = _notifications.map((n) => n.copyWith(isRead: true)).toList();
    notifyListeners();
  }

  // Delete notification
  void deleteNotification(String notificationId) {
    _notifications.removeWhere((n) => n.id == notificationId);
    notifyListeners();
  }

  // Clear all notifications
  void clearAllNotifications() {
    _notifications.clear();
    notifyListeners();
  }

  // Add new notification (for testing)
  void addNotification(NotificationModel notification) {
    _notifications.insert(0, notification);
    notifyListeners();
  }

  // Get notifications by type
  List<NotificationModel> getNotificationsByType(NotificationType type) {
    return _notifications.where((n) => n.type == type).toList();
  }

  // Get recent notifications (last 24 hours)
  List<NotificationModel> getRecentNotifications() {
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    return _notifications.where((n) => n.timestamp.isAfter(yesterday)).toList();
  }
}