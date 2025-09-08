# Memory Monitoring Guide for Flutter App

## 🔍 **How to Monitor Memory Usage**

### **1. Flutter DevTools (Recommended)**
```bash
# Run your app in debug mode
flutter run --debug

# Open DevTools in browser
flutter pub global activate devtools
flutter pub global run devtools
```

**In DevTools:**
- Go to **Memory** tab
- Click **Start Recording** 
- Navigate through your app
- Click **Stop Recording**
- Analyze memory usage patterns

### **2. VS Code Memory Profiling**
1. Install **Flutter DevTools** extension
2. Run app with `flutter run --debug`
3. Open DevTools from VS Code
4. Use Memory tab to monitor

### **3. Android Studio Profiling**
1. Run app in debug mode
2. Go to **View > Tool Windows > Profiler**
3. Select **Memory** profiler
4. Start recording and navigate app

### **4. Command Line Monitoring**
```bash
# Monitor memory usage
flutter run --verbose --profile

# Check memory leaks
flutter run --debug --verbose
```

## 🛠️ **Memory Monitoring Code Added**

I've added memory monitoring to your critical components:

### **Memory Monitor Utility**
- `lib/utils/memory_monitor.dart` - Centralized memory logging

### **Monitored Components**
- `PaginationForServiceAgreemenetTaskWidget` - Pagination widget lifecycle
- `ReturnServiceAgreementScreen` - Return screen lifecycle
- `ServiceAgreementProvider` - Provider state changes

## 📊 **What to Look For**

### **Memory Leaks Indicators:**
1. **Increasing memory usage** over time
2. **Widget rebuilds** without disposal
3. **Provider state changes** causing rebuilds
4. **Infinite loops** in data fetching

### **High Memory Usage Areas:**
1. **Large data tables** (like your agreements table)
2. **Image loading** without proper disposal
3. **Provider state** not being cleaned up
4. **Stream subscriptions** not being cancelled

## 🚨 **Current Issues Fixed**

### **Infinite Loop Fix:**
- Converted `PaginationForServiceAgreemenetTaskWidget` to StatefulWidget
- Added `_hasInitialized` flag to prevent multiple calls
- Added proper lifecycle management

### **Memory Optimization:**
- Added memory monitoring logs
- Prevented redundant data fetching
- Added proper widget disposal

## 📈 **Memory Usage Patterns to Monitor**

### **Normal Pattern:**
```
Memory usage: 50MB → 60MB → 55MB → 60MB (stable)
```

### **Memory Leak Pattern:**
```
Memory usage: 50MB → 60MB → 70MB → 80MB → 90MB (increasing)
```

### **Infinite Loop Pattern:**
```
Memory usage: 50MB → 200MB → 400MB → 800MB (exponential)
```

## 🔧 **Debugging Commands**

```bash
# Check for memory leaks
flutter run --debug --verbose

# Profile memory usage
flutter run --profile

# Check widget rebuilds
flutter run --debug --verbose --trace-startup
```

## 📱 **Platform-Specific Monitoring**

### **Android:**
```bash
adb shell dumpsys meminfo com.your.package.name
```

### **iOS:**
```bash
# Use Xcode Instruments for detailed memory analysis
```

### **Web:**
```javascript
// In browser console
console.log(performance.memory);
```

## 🎯 **Next Steps**

1. **Run the app** with the fixes applied
2. **Monitor memory usage** using DevTools
3. **Check console logs** for memory monitoring output
4. **Verify infinite loop** is resolved
5. **Test different tabs** to ensure stable memory usage

The infinite loop should now be completely resolved, and you'll have detailed memory monitoring to identify any future issues.

