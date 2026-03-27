import SwiftUI
#if canImport(UIKit)
import UIKit
#endif

struct CalendarView: View {
    @State private var selectedDate: Date? = nil
    @State private var selectedLocation: String = "Main Rink"
    @State private var selectedYear: Int
    private let locations: [String] = ["Main Rink", "Practice Rink", "Community Center", "Outdoor Rink"]
    private let calendar = Calendar.current
    private let today = Date()
    private let daysOfWeek = ["Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat"]
    
    // Available years: current year through 5 years in the future
    private var availableYears: [Int] {
        let currentYear = calendar.component(.year, from: today)
        return Array(currentYear...(currentYear + 5))
    }
    
    init() {
        let currentYear = Calendar.current.component(.year, from: Date())
        _selectedYear = State(initialValue: currentYear)
    }
    
    // Placeholder for future implementation of time slot fetching
    func times(for date: Date) -> [String] {
        return []
    }

    var body: some View {
        ZStack {
            // Gradient background
            LinearGradient(
                colors: [Color.blue.opacity(0.1), Color.cyan.opacity(0.05)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            VStack(spacing: 0) {
                // Header with icon - fixed at top
                VStack(spacing: 8) {
                    #if canImport(UIKit)
                    if UIImage(named: "Ice Lookup") != nil {
                        Image("Ice Lookup")
                            .resizable()
                            .scaledToFit()
                            .frame(height: 40)
                            .accessibilityLabel("Ice Lookup")
                    } else {
                        Image(systemName: "hockey.puck.fill")
                            .font(.system(size: 32))
                            .foregroundStyle(
                                LinearGradient(
                                    colors: [.blue, .cyan],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                            .accessibilityHidden(true)
                        Text("Ice Lookup")
                            .font(.title3)
                            .fontWeight(.bold)
                            .foregroundStyle(.primary)
                    }
                    #else
                    Image(systemName: "hockey.puck.fill")
                        .font(.system(size: 32))
                        .foregroundStyle(
                            LinearGradient(
                                colors: [.blue, .cyan],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .accessibilityHidden(true)
                    Text("Ice Lookup")
                        .font(.title3)
                        .fontWeight(.bold)
                        .foregroundStyle(.primary)
                    #endif
                }
                .padding(.top, 16)
                .padding(.bottom, 12)

                // Year and Location filters in cards
                HStack(spacing: 12) {
                    // Year picker card
                    HStack(spacing: 8) {
                        Image(systemName: "calendar")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                        Picker("Year", selection: $selectedYear) {
                            ForEach(availableYears, id: \.self) { year in
                                Text(String(year)).tag(year)
                            }
                        }
                        .pickerStyle(.menu)
                        .labelsHidden()
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 12)
                    .frame(maxWidth: .infinity)
                    .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 12))
                    .shadow(color: .black.opacity(0.05), radius: 4, x: 0, y: 2)
                    
                    // Location picker card
                    HStack(spacing: 8) {
                        Image(systemName: "location.fill")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                        Picker("Location", selection: $selectedLocation) {
                            ForEach(locations, id: \.self) { location in
                                Text(location).tag(location)
                            }
                        }
                        .pickerStyle(.menu)
                        .labelsHidden()
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 12)
                    .frame(maxWidth: .infinity)
                    .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 12))
                    .shadow(color: .black.opacity(0.05), radius: 4, x: 0, y: 2)
                }
                .padding(.horizontal)
                .padding(.bottom, 16)
                
                // Calendar card - fixed position
                VStack(spacing: 16) {
                    // Month header
                    Text(monthYearString)
                        .font(.title3)
                        .fontWeight(.semibold)
                    
                    // Day of week headers
                    HStack(spacing: 0) {
                        ForEach(daysOfWeek, id: \.self) { day in
                            Text(day)
                                .font(.caption)
                                .fontWeight(.semibold)
                                .foregroundStyle(.secondary)
                                .frame(maxWidth: .infinity)
                        }
                    }
                    .padding(.horizontal, 8)
                    
                    // Calendar grid
                    let monthRange = calendar.range(of: .day, in: .month, for: today) ?? 1..<32
                    let firstOfMonth = calendar.date(from: calendar.dateComponents([.year, .month], from: today))!
                    let firstWeekday = calendar.component(.weekday, from: firstOfMonth)
                    let dayOffset = firstWeekday - 1
                    let days = Array(monthRange)
                    let gridItems = Array(repeating: GridItem(.flexible()), count: 7)
                    
                    LazyVGrid(columns: gridItems, spacing: 12) {
                        ForEach(0 ..< dayOffset, id: \.self) { _ in
                            Text("")
                                .frame(height: 44)
                        }
                        ForEach(days, id: \.self) { day in
                            let date = calendar.date(byAdding: .day, value: day - 1, to: firstOfMonth)!
                            let isToday = calendar.isDate(date, inSameDayAs: today)
                            let isSelected = selectedDate != nil && calendar.isDate(date, inSameDayAs: selectedDate!)
                            
                            Button(action: { 
                                withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                                    selectedDate = date
                                }
                            }) {
                                Text("\(day)")
                                    .font(.body)
                                    .fontWeight(isToday ? .bold : .regular)
                                    .foregroundStyle(isSelected ? .white : (isToday ? .blue : .primary))
                                    .frame(height: 44)
                                    .frame(maxWidth: .infinity)
                                    .background {
                                        if isSelected {
                                            RoundedRectangle(cornerRadius: 12)
                                                .fill(
                                                    LinearGradient(
                                                        colors: [.blue, .cyan],
                                                        startPoint: .topLeading,
                                                        endPoint: .bottomTrailing
                                                    )
                                                )
                                                .shadow(color: .blue.opacity(0.4), radius: 8, x: 0, y: 4)
                                        } else if isToday {
                                            RoundedRectangle(cornerRadius: 12)
                                                .strokeBorder(.blue, lineWidth: 2)
                                        }
                                    }
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding(.horizontal, 8)
                }
                .padding(.vertical, 20)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 24))
                .shadow(color: .black.opacity(0.08), radius: 12, x: 0, y: 6)
                .padding(.horizontal)
                
                // Results section - scrollable
                if let selected = selectedDate {
                    ScrollView {
                        VStack(spacing: 12) {
                            HStack {
                                Image(systemName: "clock.fill")
                                    .foregroundStyle(.blue)
                                Text("Available Times")
                                    .font(.headline)
                                Spacer()
                            }
                            
                            Text("\(formatted(date: selected)) at \(selectedLocation)")
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                                .frame(maxWidth: .infinity, alignment: .leading)
                            
                            if times(for: selected).isEmpty {
                                VStack(spacing: 8) {
                                    Image(systemName: "calendar.badge.clock")
                                        .font(.system(size: 40))
                                        .foregroundStyle(.secondary)
                                    Text("No times available")
                                        .font(.subheadline)
                                        .foregroundStyle(.secondary)
                                }
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 20)
                            } else {
                                ForEach(times(for: selected), id: \.self) { time in
                                    Text(time)
                                        .padding()
                                        .frame(maxWidth: .infinity, alignment: .leading)
                                        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 12))
                                }
                            }
                        }
                        .padding(20)
                    }
                    .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 24))
                    .shadow(color: .black.opacity(0.08), radius: 12, x: 0, y: 6)
                    .padding(.horizontal)
                    .padding(.top, 16)
                    .padding(.bottom, 16)
                    .transition(.scale.combined(with: .opacity))
                } else {
                    Spacer()
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        }
    }
    
    private var monthYearString: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMMM yyyy"
        return formatter.string(from: today)
    }
    
    func formatted(date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        return formatter.string(from: date)
    }
}

#Preview("Calendar View") {
    CalendarView()
        .environmentObject(AppState())
}

#Preview("Full App") {
    ContentView()
        .environmentObject(AppState())
}

