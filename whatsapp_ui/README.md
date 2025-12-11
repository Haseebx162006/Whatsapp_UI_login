# WhatsApp UI Clone

A beautiful and authentic WhatsApp UI clone built with Flutter that replicates the look and feel of the real WhatsApp application.

## ✨ Features

### 🏠 **Home Screen**
- **Authentic WhatsApp Design**: Proper color scheme, typography, and layout
- **Tab Navigation**: Camera, Chats, Status, and Calls tabs
- **Dynamic Floating Action Button**: Changes based on the active tab
- **Proper App Bar**: Search functionality and popup menu

### 💬 **Chats Tab**
- **Realistic Chat List**: Sample conversations with proper styling
- **Online Status Indicators**: Green dots for online users
- **Unread Message Counts**: Badge indicators for unread messages
- **Pinned Chats**: Pin icon for important conversations
- **Message Previews**: Latest message snippets
- **Timestamps**: Proper time formatting

### 📱 **Individual Chat Screen**
- **Message Bubbles**: Authentic WhatsApp-style message design
- **Sent/Received Styling**: Different colors and alignments
- **Read Receipts**: Single and double tick indicators
- **Timestamp Display**: Message timing
- **Message Input**: Emoji, attachment, and camera buttons
- **Send Button**: Circular send button with proper theming

### 📊 **Status Tab**
- **My Status Section**: Add status functionality placeholder
- **Recent Updates**: Unviewed status updates with green border
- **Viewed Updates**: Previously viewed statuses
- **Status Indicators**: Visual distinction between viewed and unviewed
- **Profile Pictures**: Circular avatars with status borders

### 📞 **Calls Tab**
- **Call History**: Comprehensive call log
- **Call Types**: Voice and video call indicators
- **Call Status**: Incoming, outgoing, and missed call icons
- **Timestamps**: Proper time formatting
- **Quick Call Buttons**: Direct call functionality placeholders

### 📷 **Camera Tab**
- **Camera Interface**: Dark theme with camera controls
- **Action Buttons**: Gallery, capture, and flip camera
- **Professional Look**: Mimics real camera interface

## 🎨 **Design Features**

### **Authentic Color Scheme**
- Primary: `#075E54` (Dark Green)
- Secondary: `#25D366` (Light Green)
- Chat Background: `#E5DDD5` (Light Beige)
- Message Bubbles: `#DCF8C6` (Light Green) for sent, White for received

### **Typography & Layout**
- Proper font weights and sizes
- Authentic spacing and padding
- Material Design principles
- Responsive design

### **Interactive Elements**
- Smooth transitions
- Proper touch feedback
- Realistic animations
- Tab switching with controller

## 🏗️ **Project Structure**

```
lib/
├── data/
│   └── sample_data.dart          # Sample data for chats, statuses, calls
├── models/
│   └── chat.dart                 # Data models (Chat, Message, Status, Call)
├── screens/
│   ├── home_screen.dart          # Main app screen with tabs
│   └── chat_screen.dart          # Individual chat conversation
├── tabs/
│   ├── chats_tab.dart           # Chat list implementation
│   ├── status_tab.dart          # Status updates list
│   ├── calls_tab.dart           # Call history list
│   └── camera_tab.dart          # Camera interface
└── main.dart                     # App entry point with theming
```

## 🚀 **Getting Started**

### **Prerequisites**
- Flutter SDK (>=3.8.1)
- Dart SDK
- Android Studio / VS Code
- Android/iOS device or emulator

### **Installation**

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd whatsapp_ui
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the application**
   ```bash
   flutter run
   ```

## 📱 **Supported Platforms**
- ✅ Android
- ✅ iOS
- ✅ Web
- ✅ Windows
- ✅ macOS
- ✅ Linux

## 🔧 **Key Components**

### **Models**
- `Chat`: User information, last message, online status
- `Message`: Content, timestamp, sender information
- `Status`: User status updates with view tracking
- `Call`: Call history with type and status

### **Custom Widgets**
- `ChatListTile`: Individual chat row component
- `StatusListTile`: Status update row component
- `CallListTile`: Call history row component
- `MessageBubble`: Chat message display component

## 🎯 **Future Enhancements**

### **Planned Features**
- [ ] Real camera integration
- [ ] Image/video sharing
- [ ] Voice messages
- [ ] Group chat support
- [ ] Dark mode theme
- [ ] Chat search functionality
- [ ] Status creation and viewing
- [ ] Call functionality integration
- [ ] Push notifications
- [ ] Chat encryption indicators
- [ ] Media gallery
- [ ] Contact integration

### **Technical Improvements**
- [ ] State management (Provider/Bloc)
- [ ] Local data persistence
- [ ] Real-time messaging
- [ ] Backend integration
- [ ] Performance optimizations
- [ ] Unit and integration tests

## 🤝 **Contributing**
Contributions are welcome! Please feel free to submit a Pull Request.

## 📄 **License**
This project is for educational purposes and UI demonstration. Not affiliated with WhatsApp Inc.

## 📸 **Screenshots**
> Add screenshots of your app here

## 🙏 **Acknowledgments**
- WhatsApp Inc. for the original design inspiration
- Flutter team for the amazing framework
- Material Design for the design principles
- Unsplash for profile picture samples

---

**Note**: This is a UI clone for educational purposes only. It does not include actual messaging functionality or connection to WhatsApp servers.