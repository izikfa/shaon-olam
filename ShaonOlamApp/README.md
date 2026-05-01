# שעון בריאת העולם — Apple Watch App

## הוראות התקנה (אחרי ש-Xcode סיים להתקין)

### 1. צור פרויקט Xcode חדש
1. פתח Xcode → **File → New → Project**
2. בחר **watchOS → App** → Next
3. הגדר:
   - Product Name: **ShaonOlam**
   - Team: **Apple ID שלך** (Add Account אם צריך)
   - Bundle Identifier: `com.izikfa.shaonolam`
   - Interface: **SwiftUI**
   - Language: **Swift**
   - **Include Watch App Only:** ✅ (אם אופציה זו זמינה)
4. שמור את הפרויקט בתיקייה: `/Users/realestate/shaon olam/ShaonOlamApp/`

### 2. גרור את קבצי ה-Swift לפרויקט
מהתיקייה `Sources/` גרור לתוך הפרויקט ב-Xcode:

**ל-target הראשי (Watch App):**
- `Shared/TimeCalculator.swift`
- `WatchApp/ShaonOlamApp.swift` (מחק את הקובץ `ContentView.swift` ש-Xcode יצר אוטומטית, ואז גרור את שלי. או החלף את התוכן)
- `WatchApp/ContentView.swift`
- `WatchApp/AnalogClockView.swift`
- `WatchApp/HoursCounterView.swift`

⚠️ ב-Xcode יקפוץ דיאלוג "Add to targets" — סמן **רק את ה-Watch App target**.

### 3. הוסף Widget Extension
1. **File → New → Target**
2. בחר **watchOS → Widget Extension** → Next
3. Product Name: **ShaonOlamWidget**
4. **Include Configuration App Intent:** ❌ (לא לסמן)
5. בסיום — Xcode ייצור קובץ `ShaonOlamWidget.swift` אוטומטי. **מחק אותו** והחלף בקבצים מ-`Sources/Widget/`:
   - `ShaonOlamWidgetBundle.swift`
   - `ShaonOlamWidget.swift`
   - `Provider.swift`
6. גרור גם את `Shared/TimeCalculator.swift` והוסף לטארגט הוידג'ט (Target Membership: ✅ ShaonOlamWidget)

### 4. הרצה ל-Apple Watch
1. חבר iPhone למק (אישור Trust)
2. בעליון Xcode בחר Scheme: **ShaonOlam Watch App**
3. בחר Destination: **Apple Watch via iPhone**
4. **Cmd + R** — האפליקציה תיבנה ותותקן בשעון
5. אם זו הפעם הראשונה: ב-iPhone → Settings → General → VPN & Device Management → אשר את הפרופיל

### 5. הוספת ה-Complication לפני השעון
1. ב-Apple Watch — לחיצה ארוכה על Watch Face הנוכחי
2. **Edit** → גלול לעמוד עם complications
3. בחר slot שבראש השעון (Top / Inline)
4. גלול ובחר **שעון בריאת העולם**
5. שמור

## הערות
- חשבון Apple ID חינמי = פרובישן ל-7 ימים. אחרי שבוע צריך לחבר iPhone למק ולעשות **Cmd+R** מחדש ב-Xcode.
- אם השם `com.izikfa.shaonolam` כבר תפוס — שנה ל-`com.<your-name>.shaonolam`.
- ה-Widget מתעדכן כל דקה. המספר עצמו משתנה רק כל שעה — אבל הקצב מבטיח עדכון אמין.

## מבנה הקבצים
```
Sources/
├── Shared/
│   └── TimeCalculator.swift    ← לוגיקה משותפת (שייך ל-2 ה-targets)
├── WatchApp/
│   ├── ShaonOlamApp.swift       ← @main entry של האפליקציה
│   ├── ContentView.swift        ← מסך ראשי
│   ├── AnalogClockView.swift    ← שעון אנאלוגי
│   └── HoursCounterView.swift   ← מונה זמן
└── Widget/
    ├── ShaonOlamWidgetBundle.swift  ← @main של הוידג'ט
    ├── ShaonOlamWidget.swift        ← הגדרת ה-Widget
    └── Provider.swift               ← TimelineProvider
```
