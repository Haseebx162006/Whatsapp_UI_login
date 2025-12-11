import '../models/chat.dart';

class SampleData {
  static List<Chat> getChats() {
    return [
      Chat(
        id: '1',
        name: 'John Doe',
        lastMessage: 'Hey! How are you doing?',
        time: '2:30 PM',
        avatarUrl: 'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=150&h=150&fit=crop&crop=face',
        unreadCount: 2,
        isOnline: true,
        isPinned: true,
      ),
      Chat(
        id: '2',
        name: 'Sarah Wilson',
        lastMessage: 'Thanks for the help yesterday! 😊',
        time: '1:45 PM',
        avatarUrl: 'https://images.unsplash.com/photo-1494790108755-2616b73073c8?w=150&h=150&fit=crop&crop=face',
        unreadCount: 0,
        isOnline: false,
      ),
      Chat(
        id: '3',
        name: 'Team Flutter',
        lastMessage: 'Mike: Great work on the new feature!',
        time: '12:30 PM',
        avatarUrl: 'https://images.unsplash.com/photo-1522075469751-3847cbe54e12?w=150&h=150&fit=crop&crop=face',
        unreadCount: 5,
        isOnline: false,
      ),
      Chat(
        id: '4',
        name: 'Mom',
        lastMessage: 'Don\'t forget dinner tonight',
        time: '11:20 AM',
        avatarUrl: 'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=150&h=150&fit=crop&crop=face',
        unreadCount: 1,
        isOnline: true,
        isPinned: true,
      ),
      Chat(
        id: '5',
        name: 'Alex Johnson',
        lastMessage: 'Let\'s catch up soon!',
        time: 'Yesterday',
        avatarUrl: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=150&h=150&fit=crop&crop=face',
        unreadCount: 0,
        isOnline: false,
      ),
      Chat(
        id: '6',
        name: 'Emma Davis',
        lastMessage: 'Photo',
        time: 'Yesterday',
        avatarUrl: 'https://images.unsplash.com/photo-1554151228-14d9def656e4?w=150&h=150&fit=crop&crop=face',
        unreadCount: 0,
        isOnline: true,
      ),
      Chat(
        id: '7',
        name: 'Work Group',
        lastMessage: 'Lisa: Meeting at 3 PM today',
        time: 'Monday',
        avatarUrl: 'https://images.unsplash.com/photo-1521737852567-6949f3f9f2b5?w=150&h=150&fit=crop&crop=face',
        unreadCount: 3,
        isOnline: false,
      ),
    ];
  }

  static List<Status> getStatuses() {
    return [
      Status(
        id: 'my_status',
        name: 'My Status',
        avatarUrl: 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=150&h=150&fit=crop&crop=face',
        time: 'Tap to add status update',
        isMyStatus: true,
      ),
      Status(
        id: '1',
        name: 'John Doe',
        avatarUrl: 'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=150&h=150&fit=crop&crop=face',
        time: '30 minutes ago',
        isViewed: false,
      ),
      Status(
        id: '2',
        name: 'Sarah Wilson',
        avatarUrl: 'https://images.unsplash.com/photo-1494790108755-2616b73073c8?w=150&h=150&fit=crop&crop=face',
        time: '1 hour ago',
        isViewed: true,
      ),
      Status(
        id: '3',
        name: 'Alex Johnson',
        avatarUrl: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=150&h=150&fit=crop&crop=face',
        time: '2 hours ago',
        isViewed: false,
      ),
      Status(
        id: '4',
        name: 'Emma Davis',
        avatarUrl: 'https://images.unsplash.com/photo-1554151228-14d9def656e4?w=150&h=150&fit=crop&crop=face',
        time: '3 hours ago',
        isViewed: true,
      ),
    ];
  }

  static List<Call> getCalls() {
    return [
      Call(
        id: '1',
        name: 'John Doe',
        avatarUrl: 'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=150&h=150&fit=crop&crop=face',
        time: DateTime.now().subtract(const Duration(hours: 1)),
        type: CallType.video,
        status: CallStatus.outgoing,
      ),
      Call(
        id: '2',
        name: 'Mom',
        avatarUrl: 'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=150&h=150&fit=crop&crop=face',
        time: DateTime.now().subtract(const Duration(hours: 3)),
        type: CallType.voice,
        status: CallStatus.incoming,
      ),
      Call(
        id: '3',
        name: 'Sarah Wilson',
        avatarUrl: 'https://images.unsplash.com/photo-1494790108755-2616b73073c8?w=150&h=150&fit=crop&crop=face',
        time: DateTime.now().subtract(const Duration(days: 1)),
        type: CallType.voice,
        status: CallStatus.missed,
      ),
      Call(
        id: '4',
        name: 'Alex Johnson',
        avatarUrl: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=150&h=150&fit=crop&crop=face',
        time: DateTime.now().subtract(const Duration(days: 2)),
        type: CallType.video,
        status: CallStatus.outgoing,
      ),
    ];
  }

  static List<Message> getMessages(String chatId) {
    return [
      Message(
        id: '1',
        content: 'Hey there! How are you doing?',
        timestamp: DateTime.now().subtract(const Duration(minutes: 30)),
        isMe: false,
        isRead: true,
      ),
      Message(
        id: '2',
        content: 'I\'m doing great! Thanks for asking. How about you?',
        timestamp: DateTime.now().subtract(const Duration(minutes: 25)),
        isMe: true,
        isRead: true,
      ),
      Message(
        id: '3',
        content: 'Pretty good! Just working on some Flutter projects',
        timestamp: DateTime.now().subtract(const Duration(minutes: 20)),
        isMe: false,
        isRead: true,
      ),
      Message(
        id: '4',
        content: 'That sounds awesome! Flutter is such a great framework',
        timestamp: DateTime.now().subtract(const Duration(minutes: 15)),
        isMe: true,
        isRead: true,
      ),
      Message(
        id: '5',
        content: 'Absolutely! The hot reload feature is a game changer',
        timestamp: DateTime.now().subtract(const Duration(minutes: 10)),
        isMe: false,
        isRead: true,
      ),
      Message(
        id: '6',
        content: 'Couldn\'t agree more! 🚀',
        timestamp: DateTime.now().subtract(const Duration(minutes: 5)),
        isMe: true,
        isRead: false,
      ),
    ];
  }
}
